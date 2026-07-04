<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" isELIgnored="false" session="true" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Transfer Money</title>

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
        text-align: center;
        margin-bottom: 30px;
    }

    .sidebar a {
        display: block;
        color: white;
        text-decoration: none;
        padding: 12px;
        border-radius: 6px;
        margin-bottom: 10px;
    }

    .sidebar a:hover {
        background-color: #34495e;
    }

    /* Main */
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

    .logout {
        background-color: #e74c3c;
        color: white;
        padding: 8px 15px;
        border-radius: 6px;
        text-decoration: none;
    }

    .logout:hover {
        background-color: #c0392b;
    }

    /* Transfer Section */
    .transfer-box {
        background: white;
        padding: 25px;
        border-radius: 10px;
        box-shadow: 0 4px 10px rgba(0,0,0,0.08);
        max-width: 500px;
    }

    .transfer-box h2 {
        margin-bottom: 20px;
        color: #34495e;
    }

    .row {
        margin-bottom: 15px;
    }

    .row label {
        display: block;
        margin-bottom: 5px;
        color: #555;
    }

    .row input {
        width: 100%;
        padding: 10px;
        border: 1px solid #ddd;
        border-radius: 6px;
    }

    .btn {
        margin-top: 10px;
        padding: 10px 20px;
        background-color: #4a90e2;
        border: none;
        color: white;
        border-radius: 6px;
        cursor: pointer;
    }

    .btn:hover {
        background-color: #357abd;
    }

    .message {
        margin-top: 15px;
        font-size: 14px;
    }

    .error {
        color: red;
    }

    .success {
        color: green;
    }

</style>

</head>
<body>

<!-- Sidebar -->
<div class="sidebar">
    <h2>IBMS</h2>
    <a href="dashboard">🏠 Dashboard</a>
    <a href="balance">💰 Balance</a>

    <a href="history">📄 Statement</a>
    <a href="logout" class="logout">Logout</a>
</div>

<!-- Main -->
<div class="main">

    <div class="topbar">
        <h1>Transfer Money</h1>
        
    </div>

    <div class="transfer-box">
        <h2>Send Money</h2>

        <form action="transfer" method="post">

            <div class="row">
                <label>Receiver Email</label>
                <input type="email" name="email" required>
            </div>

            <div class="row">
                <label>Amount</label>
                <input type="number" name="amount" required>
            </div>

            <button type="submit" class="btn">Transfer</button>

        </form>

        <div class="message error">${error}</div>
        <div class="message success">${success}</div>

    </div>

</div>

</body>
</html>