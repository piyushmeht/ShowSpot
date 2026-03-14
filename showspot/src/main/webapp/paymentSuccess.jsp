<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<title>Payment Successful | ShowSpot</title>

<style>
body{
    margin:0;
    font-family:system-ui,-apple-system,BlinkMacSystemFont,"Segoe UI",sans-serif;
    background:
        radial-gradient(circle at top left,#22c55e,transparent 55%),
        radial-gradient(circle at bottom right,#020617,#000 60%);
    height:100vh;
    display:flex;
    align-items:center;
    justify-content:center;
    color:#e5e7eb;
}

.success-card{
    background:rgba(15,23,42,0.96);
    width:400px;
    max-width:100%;
    padding:34px 28px 28px;
    border-radius:22px;
    text-align:center;
    box-shadow:0 28px 75px rgba(15,23,42,0.95);
    border:1px solid rgba(148,163,184,0.6);
    backdrop-filter:blur(18px);
    animation:pop 0.7s cubic-bezier(0.22,0.61,0.36,1);
}

@keyframes pop{
    from{transform:scale(0.85) translateY(18px); opacity:0;}
    to{transform:scale(1) translateY(0); opacity:1;}
}

.checkmark{
    font-size:60px;
    color:#22c55e;
    animation:fadeIn 1s ease;
}

@keyframes fadeIn{
    from{opacity:0;}
    to{opacity:1;}
}

h2{
    margin:16px 0 8px;
    color:#f9fafb;
    letter-spacing:0.05em;
}

p{
    color:#e5e7eb;
    margin-bottom:22px;
    font-size:14px;
}

.btn{
    display:inline-block;
    padding:11px 20px;
    background:linear-gradient(90deg,#1d4ed8,#2563eb);
    color:white;
    text-decoration:none;
    border-radius:999px;
    font-weight:600;
    font-size:14px;
    box-shadow:0 18px 40px rgba(37,99,235,0.7);
    transition:background-position 0.18s ease-out,transform 0.18s ease-out,box-shadow 0.18s ease-out;
    background-size:150% 100%;
    background-position:0 0;
}

.btn:hover{
    transform:translateY(-1px);
    background-position:100% 0;
    box-shadow:0 20px 50px rgba(37,99,235,0.85);
}

.btn:active{
    transform:translateY(0);
    box-shadow:0 10px 26px rgba(37,99,235,0.9);
}

.details{
    margin-top:18px;
    font-size:13px;
    color:#9ca3af;
}
</style>

</head>
<body>

<div class="success-card">

    <div class="checkmark">✔</div>

    <h2>🎉 Payment Successful</h2>
    <p>Your booking is confirmed.</p>

    <a href="userDashboard.jsp" class="btn">Go to Dashboard</a>

    <div class="details">
        🎟 Ticket confirmation has been sent to your email.
    </div>

</div>

</body>
</html>
