<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>ShowSpot | Book Your Seat</title>

<style>
:root {
    --primary: #1e88e5;
    --primary-dark: #1565c0;
    --accent: #ffb300;
    --card-bg: rgba(255,255,255,0.96);
    --text-main: #1e293b;
}

body {
    margin: 0;
    padding: 0;
    font-family: system-ui, -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif;
    background:
        radial-gradient(circle at top left, #1e3c72, #2a5298 40%, #020617 100%),
        radial-gradient(circle at bottom right, #020617, #000000 60%);
    background-size: 220% 220%;
    color: white;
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
    width: 260px;
    height: 260px;
    background: radial-gradient(circle, rgba(248,250,252,0.35), transparent 70%);
    top: -40px;
    left: -40px;
    animation: floatOrb 22s ease-in-out infinite alternate;
}

body::after {
    width: 320px;
    height: 320px;
    background: radial-gradient(circle, rgba(59,130,246,0.45), transparent 70%);
    bottom: -80px;
    right: -60px;
    animation: floatOrb 26s ease-in-out infinite alternate-reverse;
}

.container {
    height: 100vh;
    display: flex;
    align-items: center;
    justify-content: center;
    padding: 16px;
}

.card {
    position: relative;
    background: var(--card-bg);
    color: var(--text-main);
    padding: 40px 36px 32px;
    width: 420px;
    max-width: 100%;
    text-align: center;
    border-radius: 18px;
    box-shadow: 0 22px 45px rgba(15,23,42,0.35);
    backdrop-filter: blur(14px);
    transform: translateY(20px);
    opacity: 0;
    animation: fadeInUp 0.9s cubic-bezier(0.22, 0.61, 0.36, 1) forwards;
}

.card::before {
    content: "";
    position: absolute;
    inset: -1px;
    border-radius: inherit;
    background: linear-gradient(135deg, rgba(255,255,255,0.12), rgba(255,255,255,0));
    pointer-events: none;
}

.card h1 {
    margin-bottom: 10px;
    color: #0f172a;
    letter-spacing: 0.03em;
}

.card p {
    font-size: 15px;
    margin-bottom: 28px;
    line-height: 1.7;
    color: #4b5563;
}

.btn {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    padding: 11px 24px;
    margin: 8px;
    border-radius: 999px;
    text-decoration: none;
    font-weight: 600;
    letter-spacing: 0.03em;
    color: white;
    border: 1px solid transparent;
    box-shadow: 0 10px 24px rgba(15,23,42,0.25);
    transition:
        transform 0.18s ease-out,
        box-shadow 0.18s ease-out,
        background-color 0.18s ease-out,
        border-color 0.18s ease-out,
        opacity 0.18s ease-out;
}

.login {
    background: var(--primary);
}

.register {
    background: #22c55e;
}

.btn:hover {
    transform: translateY(-2px) scale(1.02);
    box-shadow: 0 16px 35px rgba(15,23,42,0.35);
    opacity: 0.96;
}

.btn:active {
    transform: translateY(0) scale(0.98);
    box-shadow: 0 6px 16px rgba(15,23,42,0.4);
}

.footer {
    margin-top: 24px;
    font-size: 12px;
    color: #9ca3af;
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
        transform: translateY(-4px);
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

<div class="container">
    <div class="card">
        <h1>🎭 ShowSpot</h1>
        <p>
            Book your favorite shows, concerts, and live events with ease.
            Choose your seats, view availability in real-time, and enjoy a smooth booking experience.
        </p>

        <a href="login.jsp" class="btn login">Login</a>
        <a href="register.jsp" class="btn register">Register</a>

        <div class="footer">
            © 2026 ShowSpot • All Rights Reserved
        </div>
    </div>
</div>

</body>
</html>
