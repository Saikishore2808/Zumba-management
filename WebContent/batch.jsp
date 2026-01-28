<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Batch Details</title>
</head>
<body>

<h2>Batch Details</h2>

<table border="1">
    <tr>
        <th>Batch ID</th>
        <th>Batch Name</th>
        <th>Timing</th>
        <th>Trainer</th>
    </tr>

<%
    Connection con = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        con = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/zumba_db",
            "root",
            "Sai13046@"
        );

        ps = con.prepareStatement("SELECT * FROM batch");
        rs = ps.executeQuery();

        while (rs.next()) {
%>
    <tr>
        <td><%= rs.getInt("batch_id") %></td>
        <td><%= rs.getString("batch_name") %></td>
        <td><%= rs.getString("timing") %></td>
        <td><%= rs.getString("trainer_name") %></td>
    </tr>
<%
        }
    } catch (Exception e) {
        out.println("Error: " + e.getMessage());
    }
%>

</table>

</body>
</html>
