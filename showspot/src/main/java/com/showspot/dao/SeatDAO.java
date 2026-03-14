package com.showspot.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import com.showspot.model.Venue;
import com.showspot.model.Seat;
import com.showspot.util.DBConnection;

public class SeatDAO {

	public static Seat getSeatById(int seatId) {

	    String sql = "SELECT * FROM seat WHERE seat_id=?";
	    Seat s = null;

	    try (Connection con = DBConnection.getConnection();
	         PreparedStatement ps = con.prepareStatement(sql)) {

	        ps.setInt(1, seatId);
	        ResultSet rs = ps.executeQuery();

	        if (rs.next()) {
	            s = new Seat();
	            s.setSeatId(seatId);
	            s.setSeatNumber(rs.getString("seat_number"));
	            s.setPrice(rs.getDouble("price"));
	        }

	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	    return s;
	}

    // 🔹 Generate seats A1–A25 ... L1–L25
	public static void generateSeats(int showId, Venue venue) {

	    String sql = "INSERT INTO seat(seat_number, seat_row, category, price, status, show_id) VALUES (?,?,?,?,?,?)";

	    try (Connection con = DBConnection.getConnection();
	         PreparedStatement ps = con.prepareStatement(sql)) {

	        char row = 'A';

	        for (int i = 0; i < venue.getTotalRows(); i++, row++) {

	            String category;
	            double price;

	            if (row <= 'D') { category = "GOLD"; price = 500; }
	            else if (row <= 'H') { category = "SILVER"; price = 400; }
	            else { category = "PLATINUM"; price = 300; }

	            for (int seat = 1; seat <= venue.getSeatsPerRow(); seat++) {

	                ps.setString(1, row + String.valueOf(seat));
	                ps.setString(2, String.valueOf(row));
	                ps.setString(3, category);
	                ps.setDouble(4, price);
	                ps.setString(5, "AVAILABLE");
	                ps.setInt(6, showId);
	                ps.addBatch();
	            }
	        }

	        ps.executeBatch();

	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	}


    // 🔹 Fetch seats show-wise (ORDERED properly)
    public static ArrayList<Seat> getSeatsByShow(int showId) {

        ArrayList<Seat> list = new ArrayList<>();

        String sql = "SELECT * FROM seat " +
                     "WHERE show_id=? " +
                     "ORDER BY seat_row, CAST(SUBSTRING(seat_number, 2) AS UNSIGNED)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, showId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Seat s = new Seat();
                s.setSeatId(rs.getInt("seat_id"));
                s.setSeatNumber(rs.getString("seat_number"));
                s.setSeatRow(rs.getString("seat_row"));   // IMPORTANT
                s.setCategory(rs.getString("category"));
                s.setPrice(rs.getDouble("price"));
                s.setStatus(rs.getString("status"));
                list.add(s);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    // 🔹 Book seat safely
    public static boolean bookSeat(int seatId) {

        String sql = "UPDATE seat " +
                     "SET status='BOOKED' " +
                     "WHERE seat_id=? AND status='AVAILABLE'";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, seatId);
            return ps.executeUpdate() == 1;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    // 🔹 Check seat availability
    public static boolean isSeatAvailable(int seatId) {

        String sql = "SELECT status FROM seat WHERE seat_id=?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, seatId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                return "AVAILABLE".equalsIgnoreCase(rs.getString("status"));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }
}
