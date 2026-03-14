<%@ page import="java.util.ArrayList" %>
<%@ page import="com.showspot.dao.ShowDAO" %>
<%@ page import="com.showspot.model.Show" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
if (session == null || session.getAttribute("user") == null) {
    response.sendRedirect("login.jsp");
    return;
}

String search = request.getParameter("search");
ArrayList<Show> shows = ShowDAO.getAllShows(search);
%>

<!DOCTYPE html>
<html>
<head>
<title>Dashboard | ShowSpot</title>

<style>
:root{
    --bg:#f4f6f9;
    --card:#ffffff;
    --text:#111827;
    --muted:#6b7280;
    --primary:#0d6efd;
    --primary-soft:#e0edff;
}

body.dark{
    --bg:#020617;
    --card:#020617;
    --text:#e5e7eb;
    --muted:#9ca3af;
    --primary:#4dabf7;
    --primary-soft:#0b1220;
}

body{
    margin:0;
    font-family: system-ui, -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif;
    background:radial-gradient(circle at top left, #111827, var(--bg) 40%, #020617 100%);
    color:var(--text);
    transition:background 0.35s ease, color 0.25s ease;
}

header{
    background:linear-gradient(90deg, #0b1120, #1f2937);
    padding:14px 32px;
    display:flex;
    justify-content:space-between;
    align-items:center;
    color:white;
    box-shadow:0 12px 32px rgba(15,23,42,0.45);
    position:sticky;
    top:0;
    z-index:10;
    backdrop-filter:blur(14px);
}

header b{
    letter-spacing:0.06em;
}

.container{
    width:90%;
    margin:32px auto 40px;
    animation:fadeIn 0.65s ease-out;
}

.card{
    background:var(--card);
    padding:22px 24px;
    margin-bottom:18px;
    border-radius:16px;
    display:flex;
    justify-content:space-between;
    align-items:center;
    box-shadow:0 14px 32px rgba(15,23,42,0.14);
    transition:
        transform 0.18s ease-out,
        box-shadow 0.18s ease-out,
        background-color 0.18s ease-out;
    border:1px solid rgba(148,163,184,0.22);
    position:relative;
    overflow:hidden;
}

.card::before{
    content:"";
    position:absolute;
    inset:0;
    background:radial-gradient(circle at top right, rgba(59,130,246,0.12), transparent 55%);
    opacity:0;
    transition:opacity 0.18s ease-out;
    pointer-events:none;
}

.card:hover{
    transform:translateY(-3px);
    box-shadow:0 20px 45px rgba(15,23,42,0.24);
}

.card:hover::before{
    opacity:1;
}

.card h3{
    margin:0 0 6px;
}

.card p{
    margin:2px 0;
    font-size:13px;
    color:var(--muted);
}

button{
    background:var(--primary);
    border:none;
    color:white;
    padding:9px 18px;
    border-radius:999px;
    cursor:pointer;
    font-size:13px;
    font-weight:600;
    box-shadow:0 10px 22px rgba(37,99,235,0.35);
    transition:
        background-color 0.18s ease-out,
        transform 0.18s ease-out,
        box-shadow 0.18s ease-out;
}

button:hover{
    transform:translateY(-1px);
    box-shadow:0 16px 32px rgba(37,99,235,0.45);
}

button:active{
    transform:translateY(0);
    box-shadow:0 8px 18px rgba(37,99,235,0.5);
}

input{
    padding:8px 10px;
    border-radius:999px;
    border:1px solid rgba(148,163,184,0.7);
    font-size:13px;
    outline:none;
    background:rgba(15,23,42,0.02);
    color:var(--text);
    transition:
        border-color 0.18s ease-out,
        box-shadow 0.18s ease-out,
        background-color 0.18s ease-out;
}

input:focus{
    border-color:var(--primary);
    box-shadow:0 0 0 1px rgba(37,99,235,0.16);
    background:var(--primary-soft);
}

@keyframes fadeIn{
    from{
        opacity:0;
        transform:translateY(8px);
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
    <div><b>🎟 ShowSpot</b></div>

    <form method="get">
        <input type="text" name="search"
               placeholder="Search show..."
               value="<%= search != null ? search : "" %>">
        <button>Search</button>
    </form>

    <div>
        <a href="bookinghistory.jsp"><button>📜 My Bookings</button></a>
        <a href="logout"><button>Logout</button></a>
        <button onclick="toggleTheme()">🌙</button>
    </div>
</header>

<div class="container">

<% for(Show s : shows){ %>
<div class="card">
    <div>
        <h3><%= s.getShowName() %></h3>
        <p><b>Date:</b> <%= s.getShowDate() %></p>
        <p><b>Time:</b> <%= s.getShowTime() %></p>
        <p><b>Venue:</b> <%= s.getVenueName() %></p>
        <p><b>Artist:</b> <%= s.getArtist() %></p>
    </div>

    <form action="seatLayout.jsp">
        <input type="hidden" name="showId" value="<%= s.getShowId() %>">
        <button>View Seats</button>
    </form>
</div>
<% } %>

</div>

<script>
function toggleTheme(){
    document.body.classList.toggle("dark");
    localStorage.setItem("theme",
        document.body.classList.contains("dark") ? "dark" : "light");
}

if(localStorage.getItem("theme")==="dark"){
    document.body.classList.add("dark");
}
</script>

</body>
</html>
