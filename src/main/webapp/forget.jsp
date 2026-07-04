<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8" __isELIgnored__="false" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Reset Password</title>

<style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
        font-family: 'Inter', 'Segoe UI', sans-serif;
    }

    body {
        min-height: 100vh;
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        display: flex;
        justify-content: center;
        align-items: center;
        padding: 20px;
        position: relative;
        overflow: hidden;
    }

    body::before {
        content: '';
        position: absolute;
        width: 500px;
        height: 500px;
        background: rgba(255, 255, 255, 0.1);
        border-radius: 50%;
        top: -250px;
        right: -250px;
        animation: float 6s ease-in-out infinite;
    }

    body::after {
        content: '';
        position: absolute;
        width: 400px;
        height: 400px;
        background: rgba(255, 255, 255, 0.1);
        border-radius: 50%;
        bottom: -200px;
        left: -200px;
        animation: float 8s ease-in-out infinite;
    }

    @keyframes float {
        0%, 100% {
            transform: translateY(0) rotate(0deg);
        }
        50% {
            transform: translateY(-20px) rotate(10deg);
        }
    }

    .container {
        background: rgba(255, 255, 255, 0.95);
        backdrop-filter: blur(10px);
        padding: 45px 40px;
        border-radius: 20px;
        box-shadow: 0 20px 60px rgba(0, 0, 0, 0.3);
        width: 100%;
        max-width: 420px;
        position: relative;
        z-index: 1;
        animation: slideUp 0.5s ease-out;
    }

    @keyframes slideUp {
        from {
            opacity: 0;
            transform: translateY(30px);
        }
        to {
            opacity: 1;
            transform: translateY(0);
        }
    }

    .logo {
        text-align: center;
        margin-bottom: 10px;
    }

    .logo-icon {
        width: 60px;
        height: 60px;
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        border-radius: 50%;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        font-size: 28px;
        color: white;
        margin-bottom: 10px;
    }

    .container h1 {
        text-align: center;
        margin-bottom: 10px;
        color: #1a202c;
        font-size: 28px;
        font-weight: 700;
    }

    .subtitle {
        text-align: center;
        color: #718096;
        font-size: 14px;
        margin-bottom: 30px;
        line-height: 1.5;
    }

    .input-group {
        margin-bottom: 20px;
        position: relative;
    }

    .input-group label {
        font-size: 14px;
        font-weight: 600;
        color: #2d3748;
        margin-bottom: 8px;
        display: block;
    }

    .input-wrapper {
        position: relative;
    }

    .input-icon {
        position: absolute;
        left: 15px;
        top: 50%;
        transform: translateY(-50%);
        color: #a0aec0;
        font-size: 18px;
    }

    .input-group input {
        width: 100%;
        padding: 14px 15px 14px 45px;
        border: 2px solid #e2e8f0;
        border-radius: 10px;
        font-size: 15px;
        transition: all 0.3s ease;
        background: #f7fafc;
    }

    .input-group input:focus {
        border-color: #667eea;
        background: white;
        outline: none;
        box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
    }

    .input-group input:focus + .input-icon {
        color: #667eea;
    }

    .btn {
        width: 100%;
        padding: 14px;
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        border: none;
        border-radius: 10px;
        color: white;
        font-size: 16px;
        font-weight: 600;
        cursor: pointer;
        transition: all 0.3s ease;
        margin-top: 10px;
        box-shadow: 0 4px 15px rgba(102, 126, 234, 0.4);
    }

    .btn:hover {
        transform: translateY(-2px);
        box-shadow: 0 6px 20px rgba(102, 126, 234, 0.5);
    }

    .btn:active {
        transform: translateY(0);
    }

    .message {
        color: #e53e3e;
        background: #fff5f5;
        border: 1px solid #feb2b2;
        padding: 12px 15px;
        border-radius: 8px;
        font-size: 14px;
        margin-top: 15px;
        text-align: center;
        animation: shake 0.3s ease-in-out;
        display: ${message != null && message != '' ? 'block' : 'none'};
    }

    @keyframes shake {
        0%, 100% { transform: translateX(0); }
        25% { transform: translateX(-10px); }
        75% { transform: translateX(10px); }
    }

    .info-box {
        background: #ebf4ff;
        border: 1px solid #bee3f8;
        border-radius: 8px;
        padding: 12px 15px;
        margin-bottom: 20px;
        font-size: 13px;
        color: #2c5282;
        line-height: 1.5;
    }

    .info-box strong {
        display: block;
        margin-bottom: 5px;
        color: #2a4365;
    }

    .divider {
        display: flex;
        align-items: center;
        text-align: center;
        margin: 25px 0;
        color: #a0aec0;
        font-size: 13px;
    }

    .divider::before,
    .divider::after {
        content: '';
        flex: 1;
        border-bottom: 1px solid #e2e8f0;
    }

    .divider span {
        padding: 0 15px;
    }

    .footer {
        text-align: center;
        margin-top: 25px;
        font-size: 14px;
        color: #4a5568;
    }

    .footer a {
        color: #667eea;
        text-decoration: none;
        font-weight: 600;
        transition: color 0.3s ease;
    }

    .footer a:hover {
        color: #764ba2;
        text-decoration: underline;
    }

    @media (max-width: 480px) {
        .container {
            padding: 35px 25px;
        }
        
        .container h1 {
            font-size: 24px;
        }
    }
</style>

</head>
<body>

<div class="container">
    <div class="logo">
        <div class="logo-icon">🔑</div>
    </div>
    <h1>Reset Password</h1>
    <p class="subtitle">Enter your email and new password to reset your account</p>

    <div class="info-box">
        <strong>📌 Important:</strong>
        Make sure you have access to this email address. Your password will be updated immediately.
    </div>

    <form action="forget" method="get">

        <div class="input-group">
            <label>Email Address</label>
            <div class="input-wrapper">
                <input type="email" name="email" placeholder="Enter your registered email" required>
                <span class="input-icon">✉️</span>
            </div>
        </div>

        <div class="input-group">
            <label>New Password</label>
            <div class="input-wrapper">
                <input type="password" name="pass" placeholder="Create a strong password" required>
                <span class="input-icon">🔒</span>
            </div>
        </div>

        <input type="submit" value="Reset Password" class="btn">

    </form>

    <div class="message">
        ${message}
    </div>

    <div class="divider">
        <span>Remember your password?</span>
    </div>

    <div class="footer">
        <a href="login.jsp">← Back to Sign In</a>
    </div>
</div>

</body>
</html>