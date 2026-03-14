package com.showspot.dao;

import com.showspot.model.Booking;
import com.showspot.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class BookingDAO {

    // 🔹 FETCH BOOKINGS BY USER EMAIL
    public static List<Booking> getUserBookings(String email) {

        List<Booking> list = new ArrayList<>();

        String sql = "SELECT b.*, s.show_name, s.show_date, v.venue_name " +
                     "FROM booking b " +
                     "JOIN shows s ON b.show_id = s.show_id " +
                     "JOIN venue v ON s.venue_id = v.venue_id " +
                     "WHERE b.user_email = ? " +
                     "ORDER BY b.booking_date DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, email);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                Booking b = new Booking();
                b.setId(rs.getInt("id"));
                b.setShowName(rs.getString("show_name"));
                b.setShowDate(rs.getString("show_date"));
                b.setVenueName(rs.getString("venue_name"));
                b.setSeats(rs.getString("seats"));
                b.setTotalAmount(rs.getDouble("total_amount"));
                b.setBookingDate(rs.getString("booking_date"));

                list.add(b);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    // 🔹 ADD BOOKING
    public static void addBooking(String email, int showId, String seats, double amount) {

        String sql = "INSERT INTO booking(user_email, show_id, seats, total_amount) " +
                     "VALUES (?, ?, ?, ?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, email);
            ps.setInt(2, showId);
            ps.setString(3, seats);
            ps.setDouble(4, amount);

            ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
