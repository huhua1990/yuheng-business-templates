import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.concurrent.CyclicBarrier;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.Future;

public class ErpStockRaceProbe {
    public static void main(String[] args) throws Exception {
        String password = System.getenv("ERP_TEST_DB_PASSWORD");
        CyclicBarrier barrier = new CyclicBarrier(2);
        ExecutorService executor = Executors.newFixedThreadPool(2);
        try {
            java.util.concurrent.Callable<Void> task = () -> {
                try (Connection connection = DriverManager.getConnection(args[0], args[1], password);
                     Statement statement = connection.createStatement()) {
                    connection.setAutoCommit(false);
                    try (ResultSet rows = statement.executeQuery("SELECT COUNT(*) FROM erp_stock WHERE tenant_id=1 AND product_id=9 AND warehouse_id=7 AND deleted=0")) {
                        rows.next();
                        if (rows.getInt(1) != 0) throw new AssertionError("expected absent stock");
                    }
                    barrier.await();
                    statement.executeUpdate("INSERT INTO erp_stock (tenant_id,product_id,warehouse_id,count) VALUES (1,9,7,0)");
                    connection.commit();
                }
                return null;
            };
            Future<Void> first = executor.submit(task);
            Future<Void> second = executor.submit(task);
            first.get();
            second.get();
            try (Connection connection = DriverManager.getConnection(args[0], args[1], password);
                 Statement statement = connection.createStatement();
                 ResultSet rows = statement.executeQuery("SELECT COUNT(*) FROM erp_stock WHERE tenant_id=1 AND product_id=9 AND warehouse_id=7 AND deleted=0")) {
                rows.next();
                if (rows.getInt(1) != 2) throw new AssertionError("expected duplicate active stock rows");
                System.out.println("Two concurrent first inserts created two active stock rows");
            }
        } finally {
            executor.shutdownNow();
        }
    }
}
