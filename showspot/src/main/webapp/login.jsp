<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login | ShowSpot</title>

<style>
:root {
    --primary: #1e88e5;
    --primary-dark: #1565c0;
    --danger: #ef4444;
    --card-bg: rgba(255,255,255,0.98);
    --border-subtle: #e5e7eb;
}

body {
    margin: 0;
    padding: 0;
    font-family: system-ui, -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif;
    background:
        radial-gradient(circle at top left, #1e3c72, #2a5298 40%, #020617 100%),
        radial-gradient(circle at bottom right, #020617, #000000 60%);
    background-size: 220% 220%;
    height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
    animation: gradientMove 26s ease-in-out infinite alternate;
    position: relative;
    overflow: hidden;
}

body::before,
body::after {
    content: "";
    position: absolute;
    border-radius: 999px;
    filter: blur(40px);
    opacity: 0.6;
    pointer-events: none;
}

body::before {
    width: 230px;
    height: 230px;
    background: radial-gradient(circle, rgba(248,250,252,0.35), transparent 70%);
    top: -30px;
    left: -30px;
    animation: floatOrb 22s ease-in-out infinite alternate;
}

body::after {
    width: 300px;
    height: 300px;
    background: radial-gradient(circle, rgba(59,130,246,0.45), transparent 70%);
    bottom: -70px;
    right: -50px;
    animation: floatOrb 26s ease-in-out infinite alternate-reverse;
}

.login-card {
    background: var(--card-bg);
    padding: 36px 32px 30px;
    width: 380px;
    max-width: 100%;
    border-radius: 18px;
    box-shadow: 0 22px 45px rgba(15,23,42,0.4);
    border: 1px solid rgba(148,163,184,0.2);
    backdrop-filter: blur(10px);
    transform: translateY(24px);
    opacity: 0;
    animation: fadeInUp 0.85s cubic-bezier(0.22, 0.61, 0.36, 1) forwards;
}

.login-card h2 {
    text-align: center;
    color: #0f172a;
    margin-bottom: 20px;
    letter-spacing: 0.04em;
}

.form-group {
    margin-bottom: 18px;
}

label {
    display: block;
    font-weight: 600;
    margin-bottom: 6px;
    font-size: 14px;
    color: #4b5563;
}

input[type="email"],
input[type="password"] {
    width: 100%;
    padding: 10px 11px;
    border-radius: 10px;
    border: 1px solid var(--border-subtle);
    outline: none;
    font-size: 14px;
    background-color: #f9fafb;
    transition:
        border-color 0.18s ease-out,
        box-shadow 0.18s ease-out,
        background-color 0.18s ease-out,
        transform 0.12s ease-out;
}

input:focus {
    border-color: var(--primary);
    box-shadow: 0 0 0 1px rgba(37,99,235,0.15);
    background-color: #ffffff;
    transform: translateY(-1px);
}

.show-pass {
    margin-top: 8px;
    font-size: 13px;
    color: #6b7280;
    display: flex;
    align-items: center;
    gap: 4px;
}

.show-pass input {
    margin: 0;
}

button {
    width: 100%;
    padding: 12px;
    background: var(--primary);
    border: none;
    color: white;
    font-size: 15px;
    font-weight: 600;
    border-radius: 999px;
    cursor: pointer;
    box-shadow: 0 14px 30px rgba(37,99,235,0.35);
    transition:
        background-color 0.18s ease-out,
        transform 0.18s ease-out,
        box-shadow 0.18s ease-out;
}

button:hover {
    background: var(--primary-dark);
    transform: translateY(-1px);
    box-shadow: 0 18px 40px rgba(37,99,235,0.45);
}

button:active {
    transform: translateY(0);
    box-shadow: 0 8px 18px rgba(37,99,235,0.5);
}

.extra {
    text-align: center;
    margin-top: 18px;
    font-size: 13px;
    color: #6b7280;
}

.extra a {
    color: var(--primary);
    text-decoration: none;
    font-weight: 600;
}

.extra a:hover {
    text-decoration: underline;
}

@keyframes gradientMove {
    0% {
        background-position: 0% 0%;
    }
    40% {
        background-position: 40% 80%;
    }
    100% {
        background-position: 100% 20%;
    }
}

@keyframes fadeInUp {
    0% {
        transform: translateY(26px);
        opacity: 0;
    }
    60% {
        transform: translateY(-3px);
        opacity: 1;
    }
    100% {
        transform: translateY(0);
        opacity: 1;
    }
}

@keyframes floatOrb {
    0% {
        transform: translate3d(0, 0, 0) scale(1);
    }
    50% {
        transform: translate3d(20px, 20px, 0) scale(1.05);
    }
    100% {
        transform: translate3d(-10px, -10px, 0) scale(1);
    }
}
</style>
</head>

<body>

<div class="login-card">
    <h2>🔐 Login to ShowSpot</h2>

    <%
        String verified = request.getParameter("verified");
        if ("true".equals(verified)) {
    %>
    <div style="
        margin-bottom: 14px;
        padding: 10px 12px;
        border-radius: 10px;
        background: #ecfdf3;
        border: 1px solid #16a34a;
        color: #166534;
        font-size: 13px;">
        Your account has been verified successfully. You can now log in.
    </div>
    <%
        }
    %>

    <form action="login" method="post">

        <div class="form-group">
            <label>Email</label>
            <input type="email" name="email" required>
        </div>

        <div class="form-group">
            <label>Password</label>
            <input type="password" name="password" id="loginPassword" required>
        </div>

        <div class="show-pass">
            <input type="checkbox" onclick="toggleLoginPassword()"> Show Password
        </div>

        <br>
        <button type="submit">Login</button>
    </form>

    <div class="extra">
        Don’t have an account?
        <a href="register.jsp">Register</a>
    </div>
</div>

<script>

function toggleLoginPassword() {
    var pwd = document.getElementById("loginPassword");
    pwd.type = (pwd.type === "password") ? "text" : "password";
}
</script>

</body>
</html>
