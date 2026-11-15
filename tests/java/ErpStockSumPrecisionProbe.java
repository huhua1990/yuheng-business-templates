import cn.hutool.core.map.MapUtil;
import java.math.BigDecimal;
import java.util.HashMap;
import java.util.Map;

public class ErpStockSumPrecisionProbe {
    public static void main(String[] args) {
        BigDecimal expected = new BigDecimal("9007199254740993.123456");
        Map<String, Object> row = new HashMap<>();
        row.put("sum_count", expected);
        BigDecimal actual = MapUtil.get(row, "sum_count", BigDecimal.class);
        if (expected.compareTo(actual) != 0) throw new AssertionError(actual);
        row.put("sum_count", null);
        if (MapUtil.get(row, "sum_count", BigDecimal.class) != null) throw new AssertionError();
        System.out.println("DECIMAL preserved: " + actual + "; NULL handled");
    }
}
