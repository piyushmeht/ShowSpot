package com.showspot.model;
import java.util.Date;
public class Payment {
	

	    private int paymentId;
	    private int bookingId;
	    private int userId;
	    private double amount;
	    private String paymentMethod;
	    private String paymentStatus;
	    private Date paymentDate;

	    // Getters and Setters

	    public int getPaymentId() { return paymentId; }
	    public void setPaymentId(int paymentId) { this.paymentId = paymentId; }

	    public int getBookingId() { return bookingId; }
	    public void setBookingId(int bookingId) { this.bookingId = bookingId; }

	    public int getUserId() { return userId; }
	    public void setUserId(int userId) { this.userId = userId; }

	    public double getAmount() { return amount; }
	    public void setAmount(double amount) { this.amount = amount; }

	    public String getPaymentMethod() { return paymentMethod; }
	    public void setPaymentMethod(String paymentMethod) { this.paymentMethod = paymentMethod; }

	    public String getPaymentStatus() { return paymentStatus; }
	    public void setPaymentStatus(String paymentStatus) { this.paymentStatus = paymentStatus; }

	    public Date getPaymentDate() { return paymentDate; }
	    public void setPaymentDate(Date paymentDate) { this.paymentDate = paymentDate; }
	}


