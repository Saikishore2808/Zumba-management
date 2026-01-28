<%@ page import="java.util.*,com.zumba.model.Client" %>
<html>
<body>

<h2>Client List</h2>

<table border="1">
<tr>
    <th>ID</th>
    <th>Name</th>
    <th>Email</th>
    <th>Phone</th>
    <th>Batch</th>
    <th>Action</th>
</tr>

<%
List<Client> list = (List<Client>) request.getAttribute("clients");

if (list != null && !list.isEmpty()) {
    for (Client c : list) {
%>
<tr>
    <td><%= c.getClientId() %></td>
    <td><%= c.getName() %></td>
    <td><%= c.getEmail() %></td>
    <td><%= c.getPhone() %></td>
    <td>
        <%
            if (c.getBatchId() == 1) out.print("Morning Batch");
            else if (c.getBatchId() == 2) out.print("Evening Batch");
            else out.print("Not Assigned");
        %>
    </td>
    <td>
        <a href="deleteClient?id=<%= c.getClientId() %>"
           onclick="return confirm('Are you sure?')">
           Delete
        </a>
    </td>
</tr>
<%
    }
} else {
%>
<tr>
    <td colspan="6">No records found</td>
</tr>
<%
}
%>

</table>

</body>
</html>
