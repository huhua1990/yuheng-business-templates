#!/usr/bin/env python3
"""Preview and selectively apply a business-template update to a consumer.

The consumer supplies a JSON mapping because its package names and source roots
are intentionally independent from the template repository. The command never
rebuilds or deletes a consumer project implicitly.
"""

from __future__ import annotations

import argparse
import hashlib
import json
import os
import subprocess
import sys
import tempfile
from fnmatch import fnmatch
from pathlib import Path
from typing import Any


class TemplateUpdateError(Exception):
    pass


def sha256_bytes(value: bytes) -> str:
    return hashlib.sha256(value).hexdigest()


def load_mapping(path: Path) -> dict[str, Any]:
    try:
        value = json.loads(path.read_text(encoding="utf-8"))
    except (OSError, json.JSONDecodeError) as exc:
        raise TemplateUpdateError(f"cannot read mapping {path}: {exc}") from exc
    if not isinstance(value, dict) or not value.get("module") or not isinstance(value.get("mappings"), list):
        raise TemplateUpdateError("mapping must contain module and a mappings list")
    replacements = value.get("replacements", [])
    if not isinstance(replacements, list) or any(
        not isinstance(item, list) or len(item) != 2 or not all(isinstance(part, str) for part in item)
        for item in replacements
    ):
        raise TemplateUpdateError("replacements must be string pairs")
    for item in value["mappings"]:
        if not isinstance(item, dict) or not isinstance(item.get("source"), str) or not isinstance(item.get("target"), str):
            raise TemplateUpdateError("each mapping needs string source and target")
    return value


def _render_source(content: bytes, replacements: list[list[str]]) -> bytes:
    try:
        text = content.decode("utf-8")
    except UnicodeDecodeError:
        return content
    for old, new in replacements:
        text = text.replace(old, new)
    return text.encode("utf-8")


def collect_sources(template_root: Path, mapping: dict[str, Any]) -> dict[str, bytes]:
    result: dict[str, bytes] = {}
    replacements = mapping.get("replacements", [])
    for item in mapping["mappings"]:
        source = (template_root / item["source"]).resolve()
        if not source.is_relative_to(template_root.resolve()):
            raise TemplateUpdateError(f"source escapes template root: {item['source']}")
        if not source.exists():
            raise TemplateUpdateError(f"mapped source does not exist: {source}")
        files = [source] if source.is_file() else sorted(path for path in source.rglob("*") if path.is_file())
        excludes = item.get("exclude", [])
        if not isinstance(excludes, list) or any(not isinstance(pattern, str) for pattern in excludes):
            raise TemplateUpdateError("mapping exclude must be a list of glob patterns")
        for path in files:
            relative = path.relative_to(source) if source.is_dir() else Path(path.name)
            relative_posix = relative.as_posix()
            if any(fnmatch(relative_posix, pattern) for pattern in excludes):
                continue
            target_relative = Path(item["target"]) / relative
            key = target_relative.as_posix()
            if key in result:
                raise TemplateUpdateError(f"two mappings produce the same target: {key}")
            result[key] = _render_source(path.read_bytes(), replacements)
    return result


def load_state(path: Path | None) -> dict[str, Any] | None:
    if path is None:
        return None
    if not path.exists():
        return None
    try:
        value = json.loads(path.read_text(encoding="utf-8"))
    except (OSError, json.JSONDecodeError) as exc:
        raise TemplateUpdateError(f"cannot read state {path}: {exc}") from exc
    if not isinstance(value, dict) or not isinstance(value.get("files"), dict):
        raise TemplateUpdateError("state must contain a files object")
    return value


def build_state(template_root: Path, consumer_root: Path, mapping: dict[str, Any]) -> dict[str, Any]:
    sources = collect_sources(template_root, mapping)
    files = {}
    for relative, content in sorted(sources.items()):
        target = consumer_root / relative
        files[relative] = {
            "source_sha256": sha256_bytes(content),
            "target_sha256": sha256_bytes(target.read_bytes()) if target.is_file() else None,
        }
    return {"schemaVersion": 1, "module": mapping["module"], "files": files}


def classify(template_root: Path, consumer_root: Path, mapping: dict[str, Any], state: dict[str, Any] | None) -> dict[str, list[str]]:
    sources = collect_sources(template_root, mapping)
    state_files = (state or {}).get("files", {})
    target_paths = set(sources) | set(state_files)
    for item in mapping["mappings"]:
        target_root = consumer_root / item["target"]
        if target_root.is_dir():
            target_paths.update(path.relative_to(consumer_root).as_posix()
                                for path in target_root.rglob("*") if path.is_file())
    result = {name: [] for name in (
        "unchanged", "template_added", "template_changed", "consumer_only", "consumer_customized",
        "conflict", "template_deleted", "unclassified_difference",
    )}
    for relative in sorted(target_paths):
        target = consumer_root / relative
        source = sources.get(relative)
        current_source_hash = sha256_bytes(source) if source is not None else None
        current_target_hash = sha256_bytes(target.read_bytes()) if target.is_file() else None
        baseline = state_files.get(relative)
        if baseline is None:
            if source is not None and current_target_hash is None:
                result["template_added"].append(relative)
            elif source is None and current_target_hash is not None:
                result["consumer_only"].append(relative)
            elif source is not None and current_target_hash == current_source_hash:
                result["unchanged"].append(relative)
            elif source is not None and current_target_hash is not None:
                result["unclassified_difference"].append(relative)
            continue

        baseline_source = baseline.get("source_sha256")
        baseline_target = baseline.get("target_sha256")
        source_changed = current_source_hash != baseline_source
        target_changed = current_target_hash != baseline_target
        if source is None:
            if current_target_hash is None:
                result["unchanged"].append(relative)
            elif not target_changed:
                result["template_deleted"].append(relative)
            else:
                result["conflict"].append(relative)
        elif current_target_hash is None:
            result["conflict" if target_changed else "template_changed"].append(relative)
        elif source_changed and target_changed:
            result["conflict"].append(relative)
        elif source_changed:
            result["conflict" if baseline_source != baseline_target else "template_changed"].append(relative)
        elif target_changed:
            result["consumer_customized"].append(relative)
        elif not source_changed and not target_changed:
            result["unchanged"].append(relative)
        elif current_source_hash == current_target_hash:
            result["unchanged"].append(relative)
        else:
            result["unclassified_difference"].append(relative)
    return result


def _git_dirty(consumer_root: Path, paths: list[str]) -> bool:
    if not paths:
        return False
    completed = subprocess.run(
        ["git", "-C", str(consumer_root), "status", "--porcelain", "--", *paths],
        capture_output=True, text=True, check=False,
    )
    if completed.returncode != 0:
        raise TemplateUpdateError(completed.stderr.strip() or "cannot inspect consumer Git status")
    return bool(completed.stdout.strip())


def _atomic_write(path: Path, content: bytes) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    descriptor, temporary = tempfile.mkstemp(prefix=f".{path.name}.", dir=path.parent)
    try:
        with os.fdopen(descriptor, "wb") as handle:
            handle.write(content)
        os.replace(temporary, path)
    except Exception:
        try:
            os.unlink(temporary)
        except FileNotFoundError:
            pass
        raise


def write_json_atomic(path: Path, value: dict[str, Any]) -> None:
    _atomic_write(path, (json.dumps(value, ensure_ascii=False, indent=2) + "\n").encode("utf-8"))


def apply_safe_updates(template_root: Path, consumer_root: Path, mapping: dict[str, Any], state: dict[str, Any] | None,
                       report: dict[str, list[str]], allow_delete: bool = False) -> list[str]:
    blocked = report["conflict"] + report["unclassified_difference"]
    if report["template_deleted"] and not allow_delete:
        blocked += report["template_deleted"]
    if blocked:
        raise TemplateUpdateError("update stopped; review conflicts or template deletions first: " + ", ".join(blocked))
    sources = collect_sources(template_root, mapping)
    writable = report["template_added"] + report["template_changed"]
    if _git_dirty(consumer_root, writable):
        raise TemplateUpdateError("a safe update target already has an unrelated Git change")
    applied: list[str] = []
    for relative in writable:
        _atomic_write(consumer_root / relative, sources[relative])
        applied.append(relative)
    if allow_delete:
        for relative in report["template_deleted"]:
            (consumer_root / relative).unlink()
            applied.append(relative)
    return applied


def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--template-root", required=True, type=Path)
    parser.add_argument("--consumer-root", required=True, type=Path)
    parser.add_argument("--mapping", required=True, type=Path)
    parser.add_argument("--state", type=Path, help="optional baseline state from the previous template sync")
    parser.add_argument("--apply", action="store_true", help="apply safe template-only changes")
    parser.add_argument("--allow-delete", action="store_true", help="allow deletions already confirmed against the baseline")
    parser.add_argument("--record-state", type=Path, help="record a source/consumer baseline; when combined with --apply, applies updates first and then records the resulting baseline")
    return parser


def main(argv: list[str] | None = None) -> int:
    args = build_parser().parse_args(argv)
    try:
        template_root = args.template_root.resolve()
        consumer_root = args.consumer_root.resolve()
        mapping = load_mapping(args.mapping.resolve())
        state = load_state(args.state.resolve() if args.state else None)
        if args.record_state and args.record_state.exists():
            raise TemplateUpdateError(f"refusing to overwrite existing state: {args.record_state}")
        if args.record_state and not args.apply:
            baseline = build_state(template_root, consumer_root, mapping)
            write_json_atomic(args.record_state.resolve(), baseline)
            print(f"Recorded baseline state: {args.record_state.resolve()}")
            return 0
        report = classify(template_root, consumer_root, mapping, state)
        print(
            json.dumps(
                {
                    "module": mapping["module"],
                    "consumerDependencies": mapping.get("consumerDependencies", {}),
                    "consumerIntegration": mapping.get("consumerIntegration", {}),
                    "report": report,
                },
                ensure_ascii=False,
                indent=2,
            )
        )
        if not args.apply:
            print("Preview only; consumer files were not modified.")
            return 0
        applied = apply_safe_updates(template_root, consumer_root, mapping, state, report, args.allow_delete)
        print(json.dumps({"applied": applied}, ensure_ascii=False))
        if args.record_state:
            baseline = build_state(template_root, consumer_root, mapping)
            write_json_atomic(args.record_state.resolve(), baseline)
            print(f"Recorded baseline state: {args.record_state.resolve()}")
        return 0
    except (OSError, TemplateUpdateError) as exc:
        print(f"Template update stopped: {exc}", file=sys.stderr)
        return 1


if __name__ == "__main__":
    raise SystemExit(main())
