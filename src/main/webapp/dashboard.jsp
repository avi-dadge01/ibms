<%@ page import="java.util.*, com.jsp.ibms.entity.Users, com.jsp.ibms.entity.BankTransaction" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" isELIgnored="false" session="true" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Dashboard - IBMS</title>

<style>
    @import url('https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap');

    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
    }

    body {
        display: flex;
        height: 100vh;
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        font-family: 'Inter', sans-serif;
        overflow: hidden;
    }

    /* Sidebar */
    .sidebar {
        width: 260px;
        background: rgba(255, 255, 255, 0.98);
        backdrop-filter: blur(10px);
        padding: 30px 20px;
        box-shadow: 4px 0 20px rgba(0, 0, 0, 0.1);
        display: flex;
        flex-direction: column;
    }

    .sidebar-header {
        text-align: center;
        margin-bottom: 40px;
    }

    .sidebar-header h2 {
        font-size: 28px;
        font-weight: 700;
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
        background-clip: text;
        margin-bottom: 5px;
    }

    .sidebar-header p {
        font-size: 12px;
        color: #888;
        font-weight: 500;
    }

    .nav-links {
        flex: 1;
    }

    .sidebar a {
        display: flex;
        align-items: center;
        color: #555;
        text-decoration: none;
        padding: 14px 16px;
        border-radius: 12px;
        margin-bottom: 8px;
        transition: all 0.3s ease;
        font-weight: 500;
        font-size: 14px;
    }

    .sidebar a span {
        margin-right: 12px;
        font-size: 18px;
    }

    .sidebar a:hover {
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        color: white;
        transform: translateX(5px);
        box-shadow: 0 4px 15px rgba(102, 126, 234, 0.4);
    }

    .sidebar a.active {
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        color: white;
        box-shadow: 0 4px 15px rgba(102, 126, 234, 0.4);
    }

    .logout-btn {
        margin-top: auto;
        background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%) !important;
        color: white !important;
        box-shadow: 0 4px 15px rgba(245, 87, 108, 0.3);
    }

    .logout-btn:hover {
        transform: translateX(0) !important;
        box-shadow: 0 6px 20px rgba(245, 87, 108, 0.5) !important;
    }

    /* Main Content */
    .main {
        flex: 1;
        padding: 30px;
        overflow-y: auto;
        background: rgba(255, 255, 255, 0.05);
    }

    /* Custom Scrollbar */
    .main::-webkit-scrollbar {
        width: 8px;
    }

    .main::-webkit-scrollbar-track {
        background: rgba(255, 255, 255, 0.1);
        border-radius: 10px;
    }

    .main::-webkit-scrollbar-thumb {
        background: rgba(255, 255, 255, 0.3);
        border-radius: 10px;
    }

    .main::-webkit-scrollbar-thumb:hover {
        background: rgba(255, 255, 255, 0.5);
    }

    /* Topbar */
    .topbar {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-bottom: 30px;
        animation: slideDown 0.5s ease;
    }

    .topbar h1 {
        color: white;
        font-size: 32px;
        font-weight: 700;
        text-shadow: 0 2px 10px rgba(0, 0, 0, 0.2);
    }

    .topbar .date-time {
        color: rgba(255, 255, 255, 0.9);
        font-size: 14px;
        font-weight: 500;
    }

    /* Grid Layout */
    .dashboard-grid {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
        gap: 20px;
        margin-bottom: 20px;
    }

    /* Cards */
    .content-box {
        background: rgba(255, 255, 255, 0.98);
        padding: 25px;
        border-radius: 20px;
        box-shadow: 0 8px 32px rgba(0, 0, 0, 0.1);
        backdrop-filter: blur(10px);
        border: 1px solid rgba(255, 255, 255, 0.2);
        transition: all 0.3s ease;
        animation: fadeInUp 0.6s ease;
    }

    .content-box:hover {
        transform: translateY(-5px);
        box-shadow: 0 12px 40px rgba(0, 0, 0, 0.15);
    }

    .content-box h2 {
        color: #333;
        margin-bottom: 15px;
        font-size: 18px;
        font-weight: 600;
        display: flex;
        align-items: center;
    }

    .content-box h2 span {
        margin-right: 10px;
        font-size: 22px;
    }

    /* Balance Card */
    .balance-card {
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        color: white;
        position: relative;
        overflow: hidden;
    }

    .balance-card::before {
        content: '';
        position: absolute;
        top: -50%;
        right: -50%;
        width: 200%;
        height: 200%;
        background: radial-gradient(circle, rgba(255,255,255,0.1) 0%, transparent 70%);
        animation: rotate 20s linear infinite;
    }

    .balance-card h2 {
        color: rgba(255, 255, 255, 0.9);
        font-size: 14px;
        font-weight: 500;
        margin-bottom: 10px;
    }

    .balance-amount {
        font-size: 42px;
        font-weight: 700;
        margin: 15px 0;
        position: relative;
        z-index: 1;
    }

    .balance-card .card-number {
        font-size: 13px;
        opacity: 0.8;
        letter-spacing: 2px;
        margin-top: 20px;
    }

    /* Summary Cards */
    .summary-card {
        display: flex;
        justify-content: space-between;
        align-items: center;
        padding: 20px;
        margin-bottom: 12px;
        background: linear-gradient(135deg, rgba(102, 126, 234, 0.05) 0%, rgba(118, 75, 162, 0.05) 100%);
        border-radius: 12px;
        border-left: 4px solid;
    }

    .summary-card.sent {
        border-left-color: #f5576c;
    }

    .summary-card.received {
        border-left-color: #4facfe;
    }

    .summary-card .label {
        color: #666;
        font-size: 14px;
        font-weight: 500;
    }

    .summary-card .amount {
        font-size: 24px;
        font-weight: 700;
        color: #333;
    }

    /* Transactions */
    .transaction-list {
        max-height: 400px;
        overflow-y: auto;
    }

    .transaction-list::-webkit-scrollbar {
        width: 6px;
    }

    .transaction-list::-webkit-scrollbar-track {
        background: #f1f1f1;
        border-radius: 10px;
    }

    .transaction-list::-webkit-scrollbar-thumb {
        background: #ccc;
        border-radius: 10px;
    }

    .transaction-item {
        display: flex;
        justify-content: space-between;
        align-items: center;
        padding: 16px;
        margin-bottom: 10px;
        background: #f8f9ff;
        border-radius: 12px;
        transition: all 0.3s ease;
        border-left: 3px solid transparent;
    }

    .transaction-item:hover {
        background: #f0f2ff;
        transform: translateX(5px);
    }

    .transaction-item.debit {
        border-left-color: #f5576c;
    }

    .transaction-item.credit {
        border-left-color: #4facfe;
    }

    .transaction-left {
        display: flex;
        align-items: center;
    }

    .transaction-icon {
        width: 45px;
        height: 45px;
        border-radius: 12px;
        display: flex;
        align-items: center;
        justify-content: center;
        margin-right: 15px;
        font-size: 20px;
    }

    .transaction-icon.debit {
        background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
    }

    .transaction-icon.credit {
        background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
    }

    .transaction-details .type {
        font-weight: 600;
        color: #333;
        margin-bottom: 4px;
    }

    .transaction-details .time {
        font-size: 12px;
        color: #888;
    }

    .transaction-amount {
        font-size: 18px;
        font-weight: 700;
    }

    .transaction-amount.debit {
        color: #f5576c;
    }

    .transaction-amount.credit {
        color: #4facfe;
    }

    .no-transactions {
        text-align: center;
        padding: 40px;
        color: #999;
    }

    .no-transactions span {
        font-size: 48px;
        display: block;
        margin-bottom: 10px;
    }

    /* Animations */
    @keyframes fadeInUp {
        from {
            opacity: 0;
            transform: translateY(30px);
        }
        to {
            opacity: 1;
            transform: translateY(0);
        }
    }

    @keyframes slideDown {
        from {
            opacity: 0;
            transform: translateY(-20px);
        }
        to {
            opacity: 1;
            transform: translateY(0);
        }
    }

    @keyframes rotate {
        from {
            transform: rotate(0deg);
        }
        to {
            transform: rotate(360deg);
        }
    }

    /* Quick Actions */
    .quick-actions {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(150px, 1fr));
        gap: 15px;
        margin-top: 20px;
    }

    .quick-action-btn {
        padding: 15px;
        background: white;
        border-radius: 12px;
        text-align: center;
        text-decoration: none;
        color: #333;
        font-weight: 600;
        transition: all 0.3s ease;
        border: 2px solid #f0f0f0;
    }

    .quick-action-btn:hover {
        border-color: #667eea;
        transform: translateY(-3px);
        box-shadow: 0 5px 15px rgba(102, 126, 234, 0.2);
    }

    .quick-action-btn span {
        display: block;
        font-size: 28px;
        margin-bottom: 8px;
    }

    /* Responsive */
    @media (max-width: 768px) {
        body {
            flex-direction: column;
        }
        
        .sidebar {
            width: 100%;
            padding: 20px;
        }
        
        .main {
            padding: 20px;
        }
        
        .dashboard-grid {
            grid-template-columns: 1fr;
        }
    }
</style>

</head>
<body>

<!-- Sidebar -->
<div class="sidebar">
    <div class="sidebar-header">
        <h2>IBMS</h2>
        <p>Internet Banking System</p>
    </div>

    <div class="nav-links">
        <a href="dashboard" class="active">
            <span>🏠</span> Dashboard
        </a>
        <a href="balance">
            <span>💰</span> Balance
        </a>
        <a href="transfer">
            <span>💸</span> Send Money
        </a>
        <a href="history">
            <span>📄</span> Statement
        </a>
        <a href="audit-logs">
            <span>📊</span> Audit Logs
        </a>
    </div>

    <a href="logout" class="logout-btn">
        <span>🚪</span> Logout
    </a>
</div>

<!-- Main Content -->
<div class="main">
    <%
        Users user = (Users) session.getAttribute("user");
        java.text.SimpleDateFormat sdf = new java.text.SimpleDateFormat("EEEE, MMMM dd, yyyy");
        String currentDate = sdf.format(new java.util.Date());
    %>

    <!-- Topbar -->
    <div class="topbar">
        <h1>Welcome back, ${name}! 👋</h1>
        <div class="date-time"><%= currentDate %></div>
    </div>

    <!-- Dashboard Grid -->
    <div class="dashboard-grid">
        <!-- Balance Card -->
        <div class="content-box balance-card">
            <h2>CURRENT BALANCE</h2>
            <div class="balance-amount">₹ <%= String.format("%,.2f", user.getBalance()) %></div>
            <div class="card-number">Account Active</div>
        </div>

        <!-- Summary Box -->
        <div class="content-box">
            <h2><span>📈</span>Financial Summary</h2>
            <div class="summary-card sent">
                <div>
                    <div class="label">Total Sent</div>
                </div>
                <div class="amount">₹ ${sent}</div>
            </div>
            <div class="summary-card received">
                <div>
                    <div class="label">Total Received</div>
                </div>
                <div class="amount">₹ ${received}</div>
            </div>
        </div>
    </div>

    <!-- Quick Actions -->
    <div class="content-box">
        <h2><span>⚡</span>Quick Actions</h2>
        <div class="quick-actions">
            <a href="transfer" class="quick-action-btn">
                <span>💸</span>
                Send Money
            </a>
            <a href="history" class="quick-action-btn">
                <span>📊</span>
                View Statement
            </a>
            <a href="balance" class="quick-action-btn">
                <span>💰</span>
                Check Balance
            </a>
        </div>
    </div>

    <!-- Recent Transactions -->
    <div class="content-box">
        <h2><span>🕐</span>Recent Transactions</h2>

        <div class="transaction-list">
            <%
                List<BankTransaction> list = (List<BankTransaction>) request.getAttribute("recentTx");

                if (list != null && !list.isEmpty()) {
                    for (BankTransaction tx : list) {
                        String type = tx.getSenderId() == user.getId() ? "Debit" : "Credit";
                        String typeClass = type.toLowerCase();
                        String icon = type.equals("Debit") ? "↑" : "↓";
                        String sign = type.equals("Debit") ? "-" : "+";
            %>

            <div class="transaction-item <%= typeClass %>">
                <div class="transaction-left">
                    <div class="transaction-icon <%= typeClass %>">
                        <%= icon %>
                    </div>
                    <div class="transaction-details">
                        <div class="type"><%= type %></div>
                        <div class="time"><%= tx.getTransactionTime() %></div>
                    </div>
                </div>
                <div class="transaction-amount <%= typeClass %>">
                    <%= sign %> ₹ <%= String.format("%,.2f", tx.getAmount()) %>
                </div>
            </div>

            <%
                    }
                } else {
            %>

            <div class="no-transactions">
                <span>📭</span>
                <p>No transactions found</p>
            </div>

            <%
                }
            %>
        </div>
    </div>

</div>

</body>
</html>
