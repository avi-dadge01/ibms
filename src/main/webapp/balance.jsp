<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" isELIgnored="false" import="com.jsp.ibms.entity.Users"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Balance</title>

<style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
        font-family: "Segoe UI", sans-serif;
    }

    body {
        display: flex;
        height: 100vh;
        background-color: #f4f7fb;
    }

    /* Sidebar */
    .sidebar {
        width: 220px;
        background-color: #2c3e50;
        color: white;
        padding: 20px;
    }

    .sidebar h2 {
        margin-bottom: 30px;
        text-align: center;
    }

    .sidebar a {
        display: block;
        color: white;
        text-decoration: none;
        padding: 12px;
        border-radius: 6px;
        margin-bottom: 10px;
        transition: 0.2s;
    }

    .sidebar a:hover {
        background-color: #34495e;
    }

    .logout {
        background-color: #e74c3c;
    }

    .logout:hover {
        background-color: #c0392b;
    }

    /* Main Content */
    .main {
        flex: 1;
        padding: 30px;
    }

    .topbar {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-bottom: 30px;
    }

    .topbar h1 {
        color: #2c3e50;
    }

    /* Balance Card */
    .balance-card {
        background: linear-gradient(135deg, #00c6ff, #0072ff);
        color: white;
        padding: 30px;
        border-radius: 15px;
        width: 350px;
        box-shadow: 0 8px 20px rgba(0,0,0,0.1);
        transition: 0.3s;
    }

    .balance-card:hover {
        transform: translateY(-5px);
    }

    .balance-label {
        font-size: 16px;
        opacity: 0.8;
    }

    .balance-amount {
        font-size: 32px;
        font-weight: bold;
        margin-top: 10px;
    }

</style>

</head>
<body>

<%
    Users user = (Users) session.getAttribute("user");
%>

<!-- Sidebar -->
<div class="sidebar">
    <h2>IBMS</h2>

    <a href="balance">💰 Balance</a>
    <a href="transfer">💸 Send Money</a>
    <a href="history">📄 Statement</a>
    <a href="audit-logs">📊 Audit Logs</a>
    <a href="logout" class="logout">Logout</a>
</div>

<!-- Main Content -->
<div class="main">

    <div class="topbar">
        <h1>Welcome, ${user.name}</h1>
    </div>

    <!-- Balance Section -->
    <div class="balance-card">
        <div class="balance-label">Available B	alance</div>
        <div class="balance-amount">
            ₹ <%= String.format("%,.2f", user.getBalance()) %>
        </div>
    </div>

</div>

</body>
</html>