import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.Statement;

public class ErpStockBalanceProbe {
    public static void main(String[] args) throws Exception {
        String password = System.getenv("ERP_TEST_DB_PASSWORD");
        try (Connection first = DriverManager.getConnection(args[0], args[1], password);
             Connection second = DriverManager.getConnection(args[0], args[1], password)) {
            first.setAutoCommit(false);
            second.setAutoCommit(false);
            BigDecimal firstSnapshot = read(first);
            BigDecimal secondSnapshot = read(second);
            increment(first);
            first.commit();
            increment(second);
            BigDecimal secondReturned = secondSnapshot.add(BigDecimal.ONE);
            BigDecimal actual;
            try (Statement statement = second.createStatement();
                 ResultSet rows = statement.executeQuery("SELECT count FROM erp_stock WHERE id=1 FOR UPDATE")) {
                rows.next();
                actual = rows.getBigDecimal(1);
            }
            second.commit();
            if (firstSnapshot.compareTo(BigDecimal.TEN) != 0
                    || secondReturned.compareTo(new BigDecimal("11")) != 0
                    || actual.compareTo(new BigDecimal("12")) != 0) {
                throw new AssertionError("unexpected balance values");
            }
            System.out.println("second computed balance=11, actual locked balance=12");
        }
    }

    private static BigDecimal read(Connection connection) throws Exception {
        try (Statement statement = connection.createStatement();
             ResultSet rows = statement.executeQuery("SELECT count FROM erp_stock WHERE id=1")) {
            rows.next();
            return rows.getBigDecimal(1);
        }
    }

    private static void increment(Connection connection) throws Exception {
        try (Statement statement = connection.createStatement()) {
            statement.executeUpdate("UPDATE erp_stock SET count=count+1 WHERE id=1");
        }
    }
}
