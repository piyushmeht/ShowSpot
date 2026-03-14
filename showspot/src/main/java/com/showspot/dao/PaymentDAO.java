package com.showspot.dao;
import com.showspot.model.Payment;
import com.showspot.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
public class PaymentDAO {
	public boolean savePayment(Payment payment) {
	    boolean status = false;

	    try {
	        Connection con = DBConnection.getConnection();
	        String sql = "INSERT INTO payments (booking_id, user_id, amount, payment_method, payment_status) VALUES (?, ?, ?, ?, ?)";
	        PreparedStatement ps = con.prepareStatement(sql);

	        ps.setInt(1, payment.getBookingId());
	        ps.setInt(2, payment.getUserId());
	        ps.setDouble(3, payment.getAmount());
	        ps.setString(4, payment.getPaymentMethod());
	        ps.setString(5, payment.getPaymentStatus());

	        int row = ps.executeUpdate();
	        if(row > 0) status = true;

	    } catch(Exception e) {
	        e.printStackTrace();
	    }

	    return status;
	}

}
