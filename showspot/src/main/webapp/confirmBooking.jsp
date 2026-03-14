<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.util.*" %>
<%@ page import="com.showspot.dao.SeatDAO" %>
<%@ page import="com.showspot.model.Seat" %>

<%
String[] seatIds = request.getParameterValues("seatIds");
int showId = Integer.parseInt(request.getParameter("showId"));

double totalAmount = 0;
List<String> seatNumbers = new ArrayList<>();

for(String id : seatIds){
    Seat s = SeatDAO.getSeatById(Integer.parseInt(id));
    totalAmount += s.getPrice();
    seatNumbers.add(s.getSeatNumber());
}
%>

<!DOCTYPE html>
<html>
<head>
<title>Confirm Booking | ShowSpot</title>

<style>
:root{
    --primary:#1e88e5;
    --primary-dark:#1565c0;
    --accent:#f97316;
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

.confirm-card{
    background:rgba(15,23,42,0.96);
    width:430px;
    max-width:100%;
    padding:32px 30px 26px;
    border-radius:20px;
    box-shadow:0 26px 70px rgba(15,23,42,0.95);
    border:1px solid rgba(148,163,184,0.5);
    backdrop-filter:blur(18px);
    animation:fadeIn 0.7s cubic-bezier(0.22,0.61,0.36,1);
}

@keyframes fadeIn{
    from{opacity:0; transform:translateY(26px) scale(0.98);}
    to{opacity:1; transform:translateY(0) scale(1);}
}

h2{
    text-align:center;
    margin:0 0 18px;
    color:#f9fafb;
    letter-spacing:0.05em;
}

.subtitle{
    text-align:center;
    font-size:13px;
    color:#9ca3af;
    margin-bottom:18px;
}

.details{
    margin-bottom:18px;
    padding:14px 14px 12px;
    background:rgba(15,23,42,0.9);
    border-radius:14px;
    border:1px solid rgba(55,65,81,0.9);
}

.details p{
    margin:6px 0;
    font-size:14px;
}

.total{
    font-size:18px;
    font-weight:700;
    color:var(--success);
}

.btn{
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
    transition:
        background-position 0.18s ease-out,
        transform 0.18s ease-out,
        box-shadow 0.18s ease-out;
    background-size:160% 100%;
    background-position:0 0;
}

.btn:hover{
    transform:translateY(-1px);
    box-shadow:0 20px 50px rgba(22,163,74,0.85);
    background-position:100% 0;
}

.btn:active{
    transform:translateY(0);
    box-shadow:0 10px 24px rgba(22,163,74,0.9);
}

.back{
    display:block;
    text-align:center;
    margin-top:14px;
    text-decoration:none;
    color:#9ca3af;
    font-size:13px;
    transition:color 0.15s ease-out,transform 0.15s ease-out;
}

.back:hover{
    color:#e5e7eb;
    transform:translateY(-1px);
}
</style>

</head>
<body>

<div class="confirm-card">

    <h2>🎟 CONFIRM YOUR BOOKING</h2>
    <div class="subtitle">Review your seats and proceed to secure payment</div>

    <div class="details">
        <p><b>Selected Seats:</b> <%= String.join(", ", seatNumbers) %></p>
        <p class="total"><b>Total Amount:</b> ₹ <%= totalAmount %></p>
    </div>

    <form action="payment.jsp" method="post">
        <input type="hidden" name="showId" value="<%= showId %>">

        <% for(String id : seatIds){ %>
            <input type="hidden" name="seatIds" value="<%= id %>">
        <% } %>

        <input type="hidden" name="totalAmount" value="<%= totalAmount %>">

        <button class="btn">Proceed to Payment</button>
    </form>

    <a href="seatLayout.jsp?showId=<%= showId %>" class="back">
        ⬅ Change Seats
    </a>

</div>

</body>
</html>
