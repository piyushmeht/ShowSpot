<%@ page contentType="text/html; charset=UTF-8" %>
<%
String amount = request.getParameter("totalAmount");
String showId = request.getParameter("showId");
String[] seatIds = request.getParameterValues("seatIds");
%>

<!DOCTYPE html>
<html>
<head>
<title>Payment | ShowSpot</title>

<style>
:root{
    --primary:#1e88e5;
    --primary-soft:#1d4ed8;
    --success:#22c55e;
}

body{
    margin:0;
    font-family:system-ui,-apple-system,BlinkMacSystemFont,"Segoe UI",sans-serif;
    background:
        radial-gradient(circle at top left,#1d4ed8,transparent 55%),
        radial-gradient(circle at bottom right,#020617,#000 60%);
    height:100vh;
    display:flex;
    align-items:center;
    justify-content:center;
    color:#e5e7eb;
}

.payment-card{
    background:rgba(15,23,42,0.96);
    width:390px;
    max-width:100%;
    padding:30px 26px 26px;
    border-radius:20px;
    text-align:center;
    box-shadow:0 26px 70px rgba(15,23,42,0.95);
    border:1px solid rgba(148,163,184,0.5);
    backdrop-filter:blur(18px);
    animation:slideUp 0.7s cubic-bezier(0.22,0.61,0.36,1);
}

@keyframes slideUp{
    from{opacity:0; transform:translateY(26px) scale(0.98);}
    to{opacity:1; transform:translateY(0) scale(1);}
}

.payment-card h2{
    margin:0 0 8px;
    color:#f9fafb;
    letter-spacing:0.05em;
}

.subtitle{
    font-size:13px;
    color:#9ca3af;
    margin-bottom:14px;
}

.amount{
    font-size:22px;
    font-weight:bold;
    color:var(--success);
    margin-bottom:18px;
    animation:pulse 1.8s ease-in-out infinite;
}

@keyframes pulse{
    0%,100%{transform:scale(1);}
    50%{transform:scale(1.04);}
}

.qr-box{
    margin:18px 0;
}

.qr-box img{
    width:200px;
    border-radius:16px;
    box-shadow:0 10px 28px rgba(0,0,0,0.6);
}

.methods{
    text-align:left;
    margin:18px 0 16px;
}

.methods label{
    display:block;
    padding:10px 12px;
    margin-bottom:10px;
    border-radius:999px;
    cursor:pointer;
    border:1px solid rgba(55,65,81,0.9);
    background:rgba(15,23,42,0.8);
    color:#e5e7eb;
    font-size:14px;
    transition:background-color 0.18s ease-out,border-color 0.18s ease-out,transform 0.15s ease-out;
}

.methods input{
    margin-right:8px;
}

.methods label:hover{
    background:#020617;
    border-color:var(--primary);
    transform:translateY(-1px);
}

.pay-btn{
    width:100%;
    padding:13px;
    border:none;
    border-radius:999px;
    background:linear-gradient(90deg,#22c55e,#16a34a);
    color:white;
    font-size:15px;
    font-weight:600;
    cursor:pointer;
    box-shadow:0 18px 40px rgba(22,163,74,0.7);
    transition:background-position 0.18s ease-out,transform 0.18s ease-out,box-shadow 0.18s ease-out;
    background-size:160% 100%;
    background-position:0 0;
}

.pay-btn:hover{
    transform:translateY(-1px);
    box-shadow:0 20px 50px rgba(22,163,74,0.85);
    background-position:100% 0;
}

.pay-btn:active{
    transform:translateY(0);
    box-shadow:0 10px 24px rgba(22,163,74,0.9);
}

.secure{
    margin-top:13px;
    font-size:12px;
    color:#9ca3af;
}
</style>

</head>
<body>

<div class="payment-card">

    <h2>💳 SECURE PAYMENT</h2>
    <div class="subtitle">Scan & pay to confirm your show booking</div>
    <div class="amount">₹ <%= amount %></div>

    <div class="qr-box">
        <img src="assets/mock-qr.png" alt="QR Code">
    </div>

    <form action="PaymentServlet" method="post">

        <input type="hidden" name="amount" value="<%= amount %>">
        <input type="hidden" name="showId" value="<%= showId %>">

        <% for(String s : seatIds){ %>
            <input type="hidden" name="seatIds" value="<%= s %>">
        <% } %>

        <div class="methods">
            <label>
                <input type="radio" name="method" value="UPI" required> UPI
            </label>

            <label>
                <input type="radio" name="method" value="CARD"> Debit / Credit Card
            </label>
        </div>

        <button class="pay-btn">Pay Now</button>
    </form>

    <div class="secure">
        🔒 100% Secure Payment via ShowSpot
    </div>

</div>

</body>
</html>
