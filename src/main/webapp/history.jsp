<%@page import="com.jsp.ibms.entity.Users"%>
<%@page import="java.util.List"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>
    
<%@ page import="java.util.*, com.jsp.ibms.entity.BankTransaction, com.jsp.ibms.entity.Users"  %>
    
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Transaction History</title>

<style>
    body {
        font-family: "Segoe UI", sans-serif;
        background-color: #f4f7fb;
        margin: 0;
        padding: 30px;
    }

    h2 {
        color: #2c3e50;
        margin-bottom: 20px;
    }

    table {
        width: 100%;
        border-collapse: collapse;
        background-color: white;
        box-shadow: 0 4px 10px rgba(0,0,0,0.08);
        border-radius: 8px;
        overflow: hidden;
    }

    th {
        background-color: #4a90e2;
        color: white;
        padding: 12px;
        text-align: center;
    }

    td {
        padding: 12px;
        text-align: center;
        color: #333;
    }

    tr:nth-child(even) {
        background-color: #f9f9f9;
    }

    tr:hover {
        background-color: #eef3ff;
    }

    /* Debit & Credit colors */
    td:first-child {
        font-weight: bold;
    }

    tr td:first-child:contains("Debit") {
        color: red;
    }

    tr td:first-child:contains("Credit") {
        color: green;
    }

    a {
        display: inline-block;
        margin-top: 20px;
        text-decoration: none;
        color: #4a90e2;
        font-weight: 500;
    }

    a:hover {
        text-decoration: underline;
    }

</style>

</head>
<body>

<%
    Users user = (Users)session.getAttribute("user");
%>

<h2>Transaction History</h2>

<table>
    <tr>
        <th>Type</th>
        <th>Amount</th>
        <th>Date</th>
    </tr>
    
    <%
        List<BankTransaction> list = (List<BankTransaction>)request.getAttribute("txList");
    
        for(BankTransaction tx : list){
            String type = tx.getSenderId() == user.getId()?"Debit":"Credit";
    %>
    
    <tr>
        <td><%=type%></td>
        <td>₹ <%= tx.getAmount() %></td>
        <td><%=tx.getTransactionTime()%></td>
    </tr>
    
    <%} %>
</table>

<a href="dashboard.jsp">← Back to Dashboard</a>

</body>
</html>