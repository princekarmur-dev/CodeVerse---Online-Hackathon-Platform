<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>CodeVerse | Forgot Password</title>

<link href="https://fonts.googleapis.com/css2?family=Space+Grotesk:wght@400;500;600;700&family=Sora:wght@500;600;700&display=swap" rel="stylesheet">

<style>
:root {
    --bg: #f3f7fb;
    --surface: #ffffff;
    --text: #10233a;
    --muted: #5f748d;
    --border: #d9e5f1;
    --primary: #0f9d94;
    --primary-dark: #0a7f78;
    --ring: rgba(15, 157, 148, 0.2);
    --danger: #d53939;
    --danger-bg: #fff1f1;
    --shadow: 0 20px 45px rgba(16, 35, 58, 0.12);
}

body {
    margin: 0;
    font-family: 'Space Grotesk', sans-serif;
    background: radial-gradient(circle at 14% 6%, #d7eef5 0%, transparent 38%),
                radial-gradient(circle at 86% 16%, #ffe8d7 0%, transparent 36%), var(--bg);
}

.container {
    max-width: 450px;
    margin: 80px auto;
    padding: 20px;
}

.card {
    background: var(--surface);
    border-radius: 20px;
    padding: 30px;
    box-shadow: var(--shadow);
    border: 1px solid var(--border);
}

h2 {
    text-align: center;
    font-family: 'Sora', sans-serif;
    margin-bottom: 10px;
}

p {
    text-align: center;
    color: var(--muted);
    margin-bottom: 20px;
}

.input-group {
    margin-bottom: 15px;
}

.input-group label {
    font-size: 13px;
    font-weight: 600;
}

.input-group input {
    width: 100%;
    height: 44px;
    padding: 10px;
    border-radius: 12px;
    border: 1px solid var(--border);
    margin-top: 5px;
    background: #f7fbff;
}

.input-group input:focus {
    outline: none;
    border-color: var(--primary);
    box-shadow: 0 0 0 4px var(--ring);
    background: #fff;
}

.btn {
    width: 100%;
    height: 46px;
    border: none;
    border-radius: 12px;
    background: linear-gradient(135deg, var(--primary), var(--primary-dark));
    color: white;
    font-weight: 600;
    cursor: pointer;
    margin-top: 10px;
}

.alert-success {
    background: #e6fffa;
    padding: 10px;
    border-radius: 10px;
    margin-bottom: 10px;
}

.alert-danger {
    background: var(--danger-bg);
    padding: 10px;
    border-radius: 10px;
    margin-bottom: 10px;
    color: var(--danger);
}

.footer {
    text-align: center;
    margin-top: 15px;
    font-size: 14px;
}

.footer a {
    color: var(--primary-dark);
    font-weight: 600;
    text-decoration: none;
}
</style>

</head>

<body>

<div class="container">
    <div class="card">

        <h2>Forgot Password</h2>
        <p>Enter your email to receive reset link</p>

        <!-- Success -->
        <c:if test="${not empty success}">
            <div class="alert-success">${success}</div>
        </c:if>

        <!-- Error -->
        <c:if test="${not empty error}">
            <div class="alert-danger">${error}</div>
        </c:if>

        <form action="sendResetLink" method="post">

            <div class="input-group">
                <label>Email Address</label>
                <input type="email" name="email" placeholder="Enter your email" required>
            </div>

            <button type="submit" class="btn">Send Reset Link</button>

        </form>

        <div class="footer">
            <a href="login">Back to Login</a>
        </div>

    </div>
</div>

</body>
</html>