package com.showspot.model;

public class Booking {

    private int id;
    private String showName;
    private String showDate;
    private String venueName;
    private String seats;
    private double totalAmount;
    private String bookingDate;

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getShowName() { return showName; }
    public void setShowName(String showName) { this.showName = showName; }

    public String getShowDate() { return showDate; }
    public void setShowDate(String showDate) { this.showDate = showDate; }

    public String getVenueName() { return venueName; }
    public void setVenueName(String venueName) { this.venueName = venueName; }

    public String getSeats() { return seats; }
    public void setSeats(String seats) { this.seats = seats; }

    public double getTotalAmount() { return totalAmount; }
    public void setTotalAmount(double totalAmount) { this.totalAmount = totalAmount; }

    public String getBookingDate() { return bookingDate; }
    public void setBookingDate(String bookingDate) { this.bookingDate = bookingDate; }
}
