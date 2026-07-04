<%@ page import="java.util.List" %>
<%@ page import="com.jsp.ibms.entity.AuditLog" %>

<html>
<head>
    <title>Audit Logs</title>

    <style>
        body {
            font-family: Arial;
            background-color: #f4f7fb;
            padding: 20px;
        }

        h2 {
            text-align: center;
            margin-bottom: 20px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            background: white;
        }

        th, td {
            padding: 10px;
            border: 1px solid #ccc;
            text-align: center;
        }

        th {
            background-color: #2c3e50;
            color: white;
        }

        .success {
            color: green;
            font-weight: bold;
        }

        .failed {
            color: red;
            font-weight: bold;
        }

        .back {
            display: inline-block;
            margin-bottom: 15px;
            text-decoration: none;
            background: #3498db;
            color: white;
            padding: 8px 12px;
            border-radius: 5px;
        }
    </style>
</head>

<body>

<a href="dashboard.jsp" class="back">⬅ Back to Dashboard</a>

<h2>All Audit Logs</h2>

<table>
    <tr>
        <th>User ID</th>
        <th>Action</th>
        <th>Status</th>
        <th>IP</th>
        <th>Device</th>
        <th>Time</th>
    </tr>

<%
    List<AuditLog> logs = (List<AuditLog>) request.getAttribute("logs");

    if (logs != null) {
        for (AuditLog log : logs) {
%>

<tr>
    <td><%= log.getUserId() %></td>
    <td><%= log.getAction() %></td>

    <td class="<%= log.getStatus().equals("SUCCESS") ? "success" : "failed" %>">
        <%= log.getStatus() %>
    </td>

    <td><%= log.getIpAddress() %></td>
    <td><%= log.getDeviceInfo() %></td>
    <td><%= log.getTimestamp() %></td>
</tr>

<%
        }
    }
%>

</table>

</body>
</html>