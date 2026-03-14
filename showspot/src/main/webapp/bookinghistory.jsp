<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.showspot.dao.BookingDAO" %>
<%@ page import="com.showspot.model.Booking" %>
<%@ page import="com.showspot.model.User" %>

<%
User user = (User) session.getAttribute("user");
if (user == null) {
    response.sendRedirect("login.jsp");
    return;
}

List<Booking> bookings = BookingDAO.getUserBookings(user.getEmail());
%>

<!DOCTYPE html>
<html>
<head>
<title>Booking History | ShowSpot</title>

<style>
:root{
    --bg:#020617;
    --surface:#020617;
    --card:#020617;
    --text:#e5e7eb;
    --muted:#9ca3af;
    --primary:#1e88e5;
    --accent:#f97316;
}

body{
    margin:0;
    font-family:system-ui,-apple-system,BlinkMacSystemFont,"Segoe UI",sans-serif;
    background:
        radial-gradient(circle at top left,#1e3a8a,transparent 55%),
        radial-gradient(circle at bottom right,#0f172a,#020617 55%);
    color:var(--text);
}

header{
    background:linear-gradient(90deg,#020617,#0b1120,#1f2937);
    padding:16px 32px;
    display:flex;
    justify-content:space-between;
    align-items:center;
    color:#e5e7eb;
    box-shadow:0 10px 30px rgba(15,23,42,0.75);
    position:sticky;
    top:0;
    z-index:10;
}

header b{
    letter-spacing:0.08em;
}

.container{
    width:92%;
    max-width:1100px;
    margin:32px auto 40px;
    background:rgba(15,23,42,0.86);
    border-radius:20px;
    padding:24px 24px 28px;
    box-shadow:0 20px 60px rgba(15,23,42,0.9);
    border:1px solid rgba(148,163,184,0.35);
    backdrop-filter:blur(16px);
    animation:fadeInContainer 0.7s ease-out;
}

.title-row{
    display:flex;
    justify-content:space-between;
    align-items:center;
    margin-bottom:18px;
}

.title-row h2{
    margin:0;
    font-size:20px;
}

.title-row span{
    font-size:13px;
    color:var(--muted);
}

table{
    width:100%;
    border-collapse:collapse;
    overflow:hidden;
    border-radius:14px;
    background:rgba(15,23,42,0.98);
}

thead{
    background:linear-gradient(90deg,#1d4ed8,#2563eb,#4f46e5);
}

th,td{
    padding:11px 14px;
    font-size:13px;
    border-bottom:1px solid rgba(31,41,55,0.9);
}

th{
    text-align:left;
    color:#e5e7eb;
    letter-spacing:0.05em;
    text-transform:uppercase;
    font-weight:600;
}

tbody tr{
    background:rgba(15,23,42,0.9);
    transition:background-color 0.18s ease-out,transform 0.18s ease-out;
}

tbody tr:nth-child(even){
    background:rgba(15,23,42,0.84);
}

tbody tr:hover{
    background:#020617;
    transform:translateY(-1px);
}

.amount{
    color:#4ade80;
    font-weight:600;
}

.empty{
    text-align:center;
    padding:26px 0;
    font-size:14px;
    color:var(--muted);
}

@keyframes fadeInContainer{
    from{
        opacity:0;
        transform:translateY(12px);
    }
    to{
        opacity:1;
        transform:translateY(0);
    }
}
</style>
</head>

<body>

<header>
    <div><b>🎟 SHOWSPOT</b></div>
    <div style="font-size:13px;color:#9ca3af;">Your past events at a glance</div>
</header>

<div class="container">
    <div class="title-row">
        <h2>📜 Your Booking History</h2>
        <span>Relive your favourite events and shows</span>
    </div>

    <table>
        <thead>
        <tr>
            <th>Show</th>
            <th>Date</th>
            <th>Venue</th>
            <th>Seats</th>
            <th>Amount</th>
            <th>Booked On</th>
        </tr>
        </thead>
        <tbody>
        <%
        if (bookings == null || bookings.isEmpty()) {
        %>
        <tr>
            <td colspan="6" class="empty">No bookings yet. Find an event on your dashboard and grab a seat 🎭</td>
        </tr>
        <%
        } else {
            for (Booking b : bookings) {
        %>
        <tr>
            <td><%= b.getShowName() %></td>
            <td><%= b.getShowDate() %></td>
            <td><%= b.getVenueName() %></td>
            <td><%= b.getSeats() %></td>
            <td class="amount">₹ <%= b.getTotalAmount() %></td>
            <td><%= b.getBookingDate() %></td>
        </tr>
        <%
            }
        }
        %>
        </tbody>
    </table>
</div>

</body>
</html>
