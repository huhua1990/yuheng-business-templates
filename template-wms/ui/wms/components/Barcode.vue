<template>
  <div v-loading="loading" class="inline-block" :style="wrapStyle">
    <canvas v-if="isQRCode" ref="canvasRef" class="block max-w-full"></canvas>
    <img v-else ref="imgRef" alt="barcode" class="block max-w-full" />
  </div>
</template>

<script lang="ts" setup>
import { computed, nextTick, ref, unref, watch } from 'vue'
import QRCode, { QRCodeRenderersOptions } from 'qrcode'
import JsBarcode from 'jsbarcode'
import { propTypes } from 'yuheng-ui/compat/utils/propTypes'
import { BarcodeFormatEnum, BARCODE_FORMAT_MAP } from '@/views/wms/utils/barcode'

defineOptions({ name: 'WmsBarcode' })

const props = defineProps({
  content: propTypes.string.def(''),
  format: propTypes.number.def(BarcodeFormatEnum.QR_CODE),
  width: propTypes.number.def(200),
  height: propTypes.number.def(100),
  displayValue: propTypes.bool.def(true)
})

const emit = defineEmits(['done'])
const loading = ref(true)
const canvasRef = ref<Nullable<HTMLCanvasElement>>(null)
const imgRef = ref<Nullable<HTMLImageElement>>(null)
const isQRCode = computed(() => props.format === BarcodeFormatEnum.QR_CODE)
const wrapStyle = computed(() =>
  isQRCode.value ? { width: `${props.width}px`, height: `${props.width}px` } : { width: `${props.width}px` }
)

const generateBarcode = async () => {
  if (!props.content) {
    loading.value = false
    return
  }

  await nextTick()
  loading.value = true
  try {
    if (isQRCode.value) {
      const options: QRCodeRenderersOptions = { errorCorrectionLevel: 'M', width: props.width }
      await QRCode.toCanvas(unref(canvasRef) as HTMLCanvasElement, props.content, options)
      emit('done', (unref(canvasRef) as HTMLCanvasElement).toDataURL())
    } else {
      JsBarcode(unref(imgRef) as HTMLImageElement, props.content, {
        format: BARCODE_FORMAT_MAP[props.format as BarcodeFormatEnum] || 'CODE39',
        width: 2,
        height: props.height,
        displayValue: props.displayValue,
        margin: 10
      })
      emit('done', (unref(imgRef) as HTMLImageElement).src)
    }
  } catch (error) {
    console.error('生成条码失败:', error)
  } finally {
    loading.value = false
  }
}

watch(() => [props.content, props.format], () => props.content && generateBarcode(), { immediate: true })

const getImageBase64 = (): string => {
  if (isQRCode.value) return (unref(canvasRef) as HTMLCanvasElement)?.toDataURL() || ''
  return (unref(imgRef) as HTMLImageElement)?.src || ''
}

defineExpose({ getImageBase64 })
</script>
