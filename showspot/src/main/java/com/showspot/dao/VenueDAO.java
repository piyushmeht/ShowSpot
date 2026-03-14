package com.showspot.dao;

import java.sql.*;
import java.util.ArrayList;
import com.showspot.model.Venue;
import com.showspot.util.DBConnection;

public class VenueDAO {

    public static ArrayList<Venue> getAllVenues() {

        ArrayList<Venue> list = new ArrayList<>();
        String sql = "SELECT * FROM venue";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Venue v = new Venue();
                v.setVenueId(rs.getInt("venue_id"));
                v.setVenueName(rs.getString("venue_name"));
                v.setTotalRows(rs.getInt("total_rows"));
                v.setSeatsPerRow(rs.getInt("seats_per_row"));
                list.add(v);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }
}
