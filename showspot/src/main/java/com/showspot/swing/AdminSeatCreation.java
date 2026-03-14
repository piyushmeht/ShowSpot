package com.showspot.swing;

import javax.swing.*;
import java.awt.*;
import java.time.LocalDate;
import java.time.format.DateTimeParseException;
import java.util.List;

import com.showspot.dao.SeatDAO;
import com.showspot.dao.ShowDAO;
import com.showspot.dao.VenueDAO;
import com.showspot.model.Show;
import com.showspot.model.Venue;

public class AdminSeatCreation extends JFrame {

    private JTextField txtShowName, txtShowTime, txtShowDate, txtArtist;
    private JComboBox<Venue> cmbVenue;
   public AdminSeatCreation() {

        setTitle("Admin - Create Show");
        setSize(480, 470);
        setLocationRelativeTo(null);
        setDefaultCloseOperation(JFrame.DISPOSE_ON_CLOSE);
        setLayout(null);

        Font f = new Font("Arial", Font.BOLD, 13);

        JLabel title = new JLabel("Create New Show");
        title.setFont(new Font("Arial", Font.BOLD, 18));
        title.setBounds(150, 15, 250, 30);
        add(title);

        addLabel("Show Name:", 60, f);
        txtShowName = addField(200, 60);

        addLabel("Show Date (YYYY-MM-DD):", 100, f);
        txtShowDate = addField(200, 100);

        addLabel("Show Time:", 140, f);
        txtShowTime = addField(200, 140);

        addLabel("Venue:", 180, f);
        cmbVenue = new JComboBox<>();
        cmbVenue.setBounds(200, 180, 200, 25);
        add(cmbVenue);
        loadVenues();

        addLabel("Artist:", 220, f);
        txtArtist = addField(200, 220);

        JButton btn = new JButton("Create Show");
        btn.setBounds(170, 290, 150, 40);
        btn.setBackground(new Color(0, 102, 204));
        btn.setForeground(Color.WHITE);
        add(btn);

        btn.addActionListener(e -> createShow());

        setVisible(true);
    }

    private void addLabel(String t, int y, Font f) {
        JLabel l = new JLabel(t);
        l.setFont(f);
        l.setBounds(60, y, 160, 25);
        add(l);
    }

    private JTextField addField(int x, int y) {
        JTextField t = new JTextField();
        t.setBounds(x, y, 200, 25);
        add(t);
        return t;
    }

    private void loadVenues() {
        List<Venue> venues = VenueDAO.getAllVenues();
        for (Venue v : venues) cmbVenue.addItem(v);
    }

    private void createShow() {

        String name = txtShowName.getText().trim();
        String time = txtShowTime.getText().trim();
        String dateStr = txtShowDate.getText().trim();
        String artist = txtArtist.getText().trim();
        Venue venue = (Venue) cmbVenue.getSelectedItem();

        if (name.isEmpty() || time.isEmpty() || dateStr.isEmpty() || artist.isEmpty() || venue == null) {
            JOptionPane.showMessageDialog(this, "All fields are required!");
            return;
        }

        // 🔥 DATE VALIDATION
        LocalDate date;
        try {
            date = LocalDate.parse(dateStr); // yyyy-MM-dd
        } catch (DateTimeParseException ex) {
            JOptionPane.showMessageDialog(this,
                    "Invalid date format!\nUse YYYY-MM-DD",
                    "Date Error",
                    JOptionPane.ERROR_MESSAGE);
            return;
        }

        Show show = new Show();
        show.setShowName(name);
        show.setShowTime(time);
        show.setShowDate(date.toString());
        show.setArtist(artist);
        show.setVenueId(venue.getVenueId());

        int showId = ShowDAO.addShow(show);

        if (showId <= 0) {
            JOptionPane.showMessageDialog(this,
                    "Show creation failed!",
                    "Error",
                    JOptionPane.ERROR_MESSAGE);
            return;
        }

        // 🔥 SEAT GENERATION
        SeatDAO.generateSeats(showId, venue);

        JOptionPane.showMessageDialog(this,
                "Show created successfully!\nSeats generated automatically.",
                "Success",
                JOptionPane.INFORMATION_MESSAGE);

        clear();
    }

    private void clear() {
        txtShowName.setText("");
        txtShowTime.setText("");
        txtShowDate.setText("");
        txtArtist.setText("");
        cmbVenue.setSelectedIndex(0);
    }

    public static void main(String[] args) {
        SwingUtilities.invokeLater(AdminSeatCreation::new);
    }
}
