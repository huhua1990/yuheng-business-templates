import cn.hutool.core.bean.BeanUtil;
import com.yuheng.template.crm.controller.admin.business.vo.status.CrmBusinessStatusRespVO;
import com.yuheng.template.crm.controller.admin.business.vo.status.CrmBusinessStatusSaveReqVO;
import com.yuheng.template.crm.dal.dataobject.business.CrmBusinessStatusDO;

import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class CrmPercentRoundTrip {
    public static void main(String[] args) throws Exception {
        BigDecimal expected = new BigDecimal("12.34");
        CrmBusinessStatusSaveReqVO.Status request = new CrmBusinessStatusSaveReqVO.Status();
        request.setPercent(expected);
        CrmBusinessStatusDO status = BeanUtil.toBean(request, CrmBusinessStatusDO.class);
        assertValue(expected, status.getPercent());

        try (Connection connection = DriverManager.getConnection(args[0], args[1], System.getenv("CRM_TEST_DB_PASSWORD"));
             PreparedStatement insert = connection.prepareStatement(
                     "INSERT INTO crm_business_status (type_id, name, percent, sort) VALUES (1, 'test', ?, 1)");
             PreparedStatement select = connection.prepareStatement(
                     "SELECT percent FROM crm_business_status WHERE name = 'test'")) {
            insert.setBigDecimal(1, status.getPercent());
            insert.executeUpdate();
            try (ResultSet rows = select.executeQuery()) {
                if (!rows.next()) throw new AssertionError("missing row");
                status.setPercent(rows.getBigDecimal(1));
            }
        }
        CrmBusinessStatusRespVO.Status response = BeanUtil.toBean(status, CrmBusinessStatusRespVO.Status.class);
        assertValue(expected, response.getPercent());
        System.out.println("CRM percent request -> DO -> MySQL -> response: 12.34");
    }

    private static void assertValue(BigDecimal expected, BigDecimal actual) {
        if (actual == null || expected.compareTo(actual) != 0) {
            throw new AssertionError("expected " + expected + ", got " + actual);
        }
    }
}
