<%@ page import="java.sql.*" %>
<%
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection c = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/shopping_cart?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC",
                "root","root"); // ← replace second "root" with your actual DB password if different
        PreparedStatement ps = c.prepareStatement("SELECT COUNT(*) FROM product");
        ResultSet rs = ps.executeQuery();
        rs.next();
        out.println("DB OK - products = " + rs.getInt(1));
        rs.close();
        ps.close();
        c.close();
    } catch (Throwable t) {
        out.println("DB ERROR: " + t.getClass().getName() + " - " + t.getMessage());
        for (StackTraceElement e : t.getStackTrace()) {
            out.println("<br/>" + e.toString());
        }
    }
%>
