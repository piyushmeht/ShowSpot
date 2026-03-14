<%@ page import="java.util.*" %>
<%@ page import="com.showspot.dao.SeatDAO" %>
<%@ page import="com.showspot.model.Seat" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<%
int showId = Integer.parseInt(request.getParameter("showId"));
ArrayList<Seat> seats = SeatDAO.getSeatsByShow(showId);

Map<String, List<Seat>> seatMap = new TreeMap<>();

for(Seat s : seats){
    seatMap.computeIfAbsent(s.getSeatRow(), k->new ArrayList<>()).add(s);
}

for(List<Seat> rowSeats : seatMap.values()){
    rowSeats.sort(Comparator.comparingInt(
        seat -> Integer.parseInt(seat.getSeatNumber().substring(1))
    ));
}
%>

<!DOCTYPE html>
<html>
<head>
<title>Seat Layout | ShowSpot</title>

<style>
body{
    font-family: system-ui,-apple-system,BlinkMacSystemFont,"Segoe UI",sans-serif;
    background:
        radial-gradient(circle at top left,#1d4ed8,transparent 55%),
        radial-gradient(circle at bottom right,#020617,#000 60%);
    text-align:center;
    color:#e5e7eb;
    margin:0;
    min-height:100vh;
    display:flex;
    flex-direction:column;
    align-items:center;
}

h2{
    margin-top:22px;
    margin-bottom:6px;
}

.subtitle{
    font-size:13px;
    color:#9ca3af;
    margin-bottom:14px;
}

.stage{
    width:80%;
    margin:20px auto 30px;
    padding:14px 0;
    border-radius:40px;
    background:linear-gradient(90deg,#0f172a,#1e293b);
    border:2px solid rgba(148,163,184,0.6);
    box-shadow:0 20px 50px rgba(15,23,42,0.9);
    font-size:18px;
    letter-spacing:0.3em;
    font-weight:700;
}
.layout-shell{
    margin-top:6px;
    padding:18px 16px 24px;
    border-radius:22px;
    background:rgba(15,23,42,0.92);
    border:1px solid rgba(148,163,184,0.6);
    box-shadow:0 22px 60px rgba(15,23,42,0.9);
    display:inline-block;
    animation:fadeIn 0.65s ease-out;
}

.row{
    display:flex;
    justify-content:center;
    margin-bottom:10px;
}

/* Hide checkbox */
.seat-checkbox{
    display:none;
}

/* Seat style */
.seat-label{
    width:40px;
    height:40px;
    margin:5px;
    display:flex;
    align-items:center;
    justify-content:center;
    border-radius:10px;
    cursor:pointer;
    font-weight:600;
    transition:transform 0.18s ease-out,box-shadow 0.18s ease-out,filter 0.18s ease-out;
    box-shadow:0 8px 18px rgba(0,0,0,0.4);
}

/* Seat Categories */
.gold{
    background:linear-gradient(135deg,#facc15,#f97316);
    color:black;
}

.silver{
    background:linear-gradient(135deg,#e5e7eb,#9ca3af);
    color:black;
}

.platinum{
    background:linear-gradient(135deg,#f9fafb,#a855f7);
    color:#020617;
}

/* When seat selected */
.seat-checkbox:checked + .seat-label{
    transform:translateY(-2px) scale(1.06);
    box-shadow:0 14px 30px rgba(34,197,94,0.8);
    filter:brightness(1.08);
    color:green;
}

/* Booked seat */
.booked{
    background:#ef4444 !important;
    color:white;
    cursor:not-allowed;
    box-shadow:none;
    opacity:0.85;
}

.legend{
    margin-bottom:16px;
}

.legend span{
    padding:8px 15px;
    border-radius:999px;
    margin:5px;
    display:inline-block;
    font-weight:600;
    font-size:12px;
    box-shadow:0 10px 24px rgba(15,23,42,0.7);
}

.cta-wrap{
    margin-top:18px;
}

.cta-button{
    padding:11px 26px;
    font-size:15px;
    border-radius:999px;
    border:none;
    cursor:pointer;
    background:linear-gradient(90deg,#22c55e,#16a34a);
    color:white;
    font-weight:600;
    box-shadow:0 18px 40px rgba(22,163,74,0.8);
    transition:transform 0.18s ease-out,box-shadow 0.18s ease-out,background-position 0.18s ease-out;
    background-size:160% 100%;
    background-position:0 0;
}

.cta-button:hover{
    transform:translateY(-1px);
    box-shadow:0 22px 55px rgba(22,163,74,0.9);
    background-position:100% 0;
}

.cta-button:active{
    transform:translateY(0);
    box-shadow:0 12px 26px rgba(22,163,74,1);
}

@keyframes fadeIn{
    from{
        opacity:0;
        transform:translateY(10px);
    }
    to{
        opacity:1;
        transform:translateY(0);
    }
}
</style>
</head>

<body>

<h2>🎟 Select Seats</h2>
<div class="subtitle">Choose the perfect view for your event</div>
<div class="legend-top">
    <span class="gold">GOLD 500</span>
    <span class="silver">SILVER 400</span>
    <span class="platinum">PLATINUM 300</span>
</div>

<div class="legend">
    <span style="background:#ef4444;color:white;">BOOKED</span>
</div>
<div class="stage">STAGE</div>


<!-- CHANGE ACTION TO CONFIRM PAGE -->
<form action="confirmBooking.jsp" method="post">
<input type="hidden" name="showId" value="<%=showId%>">

<div class="layout-shell">

<%
for(Map.Entry<String,List<Seat>> entry:seatMap.entrySet()){
%>

<div class="row">

<%
for(Seat s:entry.getValue()){

	String rawCat = s.getCategory();
	String cat = "silver";
	if(s.getCategory() != null){
	    cat = s.getCategory().trim().toLowerCase();
	}
	
	if(rawCat != null){
	    rawCat = rawCat.trim().toLowerCase();

	    if(rawCat.equals("gold")){
	        cat = "gold";
	    }
	    else if(rawCat.equals("platinum")){
	        cat = "platinum";
	    }
	    else{
	        cat = "silver";
	    }
	}

    boolean booked = "BOOKED".equalsIgnoreCase(
            s.getStatus()!=null ? s.getStatus() : ""
    );
%>

    <input type="checkbox"
           class="seat-checkbox"
           id="seat<%=s.getSeatId()%>"
           name="seatIds"
           value="<%=s.getSeatId()%>"
           <%= booked?"disabled":"" %>>

    <label for="seat<%=s.getSeatId()%>"
       class="seat-label <%=cat%> <%=booked?"booked":""%>">
    
        <%=s.getSeatNumber()%>
    </label>

<% } %>

</div>

<% } %>

</div>

<div class="cta-wrap">
    <button type="submit" class="cta-button">
        Confirm Booking
    </button>
</div>

</form>

</body>
</html>
