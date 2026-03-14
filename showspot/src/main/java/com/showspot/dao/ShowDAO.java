package com.showspot.dao;

import java.sql.*;
import java.util.ArrayList;

import com.showspot.model.Show;
import com.showspot.util.DBConnection;

public class ShowDAO {

    // ✅ GET SHOW BY ID (USED FOR EMAIL)
    public static Show getShowById(int showId) {

        Show show = null;

        String sql =
            "SELECT s.show_id, s.show_name, v.venue_name " +
            "FROM shows s " +
            "JOIN venue v ON s.venue_id = v.venue_id " +
            "WHERE s.show_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, showId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                show = new Show();
                show.setShowId(rs.getInt("show_id"));
                show.setShowName(rs.getString("show_name"));
                show.setVenueName(rs.getString("venue_name"));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return show;
    }
    public static ArrayList<Show> getAllShows(String search) {

        ArrayList<Show> list = new ArrayList<>();

        String sql =
            "SELECT s.show_id, s.show_name, s.show_time, s.show_date, " +
            "v.venue_name, s.artist " +
            "FROM shows s " +
            "JOIN venue v ON s.venue_id = v.venue_id ";

        if (search != null && !search.trim().isEmpty()) {
            sql += "WHERE LOWER(s.show_name) LIKE ? ";
        }

        sql += "ORDER BY s.show_id DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            if (search != null && !search.trim().isEmpty()) {
                ps.setString(1, "%" + search.toLowerCase() + "%");
            }

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Show show = new Show();
                show.setShowId(rs.getInt("show_id"));
                show.setShowName(rs.getString("show_name"));
                show.setShowTime(rs.getString("show_time"));
                show.setShowDate(rs.getString("show_date"));
                show.setVenueName(rs.getString("venue_name"));
                show.setArtist(rs.getString("artist"));

                list.add(show);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }
    public static int addShow(Show show) {

        int generatedId = -1;

        String sql = "INSERT INTO shows (show_name, show_time, show_date, venue_id, artist) "
                   + "VALUES (?, ?, ?, ?, ?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {

            ps.setString(1, show.getShowName());
            ps.setString(2, show.getShowTime());
            ps.setString(3, show.getShowDate());
            ps.setInt(4, show.getVenueId());
            ps.setString(5, show.getArtist());

            int rows = ps.executeUpdate();

            if (rows > 0) {
                ResultSet rs = ps.getGeneratedKeys();
                if (rs.next()) {
                    generatedId = rs.getInt(1);
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return generatedId;
    }


}
