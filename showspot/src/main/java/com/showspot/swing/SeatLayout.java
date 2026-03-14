package com.showspot.swing;

import javax.swing.*;
import java.awt.*;
import java.util.ArrayList;

import com.showspot.dao.SeatDAO;
import com.showspot.model.Seat;

public class SeatLayout extends JFrame {

    private JPanel seatPanel;
    private int showId;

    public SeatLayout(int showId) {

        this.showId = showId;

        setTitle("Seat Availability");
        setSize(800, 600);
        setLocationRelativeTo(null);
        setDefaultCloseOperation(JFrame.DISPOSE_ON_CLOSE);

        seatPanel = new JPanel(new GridLayout(0, 10, 10, 10));
        seatPanel.setBorder(BorderFactory.createEmptyBorder(10, 10, 10, 10));

        loadSeats();

        add(new JScrollPane(seatPanel));
        setVisible(true);
    }

    private void loadSeats() {

        seatPanel.removeAll();

        ArrayList<Seat> seats = SeatDAO.getSeatsByShow(showId);

        if (seats == null || seats.isEmpty()) {
            JOptionPane.showMessageDialog(
                    this,
                    "No seats found for this show.",
                    "Information",
                    JOptionPane.INFORMATION_MESSAGE
            );
            return;
        }

        for (Seat seat : seats) {

            JButton btn = new JButton(seat.getSeatNumber());
            btn.setFont(new Font("Arial", Font.BOLD, 12));
            btn.setOpaque(true);
            btn.setBorderPainted(false);

            if ("AVAILABLE".equalsIgnoreCase(seat.getStatus())) {

                btn.setBackground(new Color(0, 160, 0));
                btn.setForeground(Color.WHITE);

                btn.addActionListener(e -> bookSeat(seat));

            } else {
                btn.setBackground(Color.RED);
                btn.setForeground(Color.WHITE);
                btn.setEnabled(false);
            }

            seatPanel.add(btn);
        }

        seatPanel.revalidate();
        seatPanel.repaint();
    }

    private void bookSeat(Seat seat) {

        int confirm = JOptionPane.showConfirmDialog(
                this,
                "Book Seat " + seat.getSeatNumber() + "?",
                "Confirm Booking",
                JOptionPane.YES_NO_OPTION
        );

        if (confirm != JOptionPane.YES_OPTION) return;

        if (!SeatDAO.isSeatAvailable(seat.getSeatId())) {
            JOptionPane.showMessageDialog(this,
                    "Seat already booked!",
                    "Unavailable",
                    JOptionPane.WARNING_MESSAGE);
            loadSeats();
            return;
        }

        if (SeatDAO.bookSeat(seat.getSeatId())) {
            JOptionPane.showMessageDialog(this,
                    "Seat booked successfully!",
                    "Success",
                    JOptionPane.INFORMATION_MESSAGE);
            loadSeats();
        } else {
            JOptionPane.showMessageDialog(this,
                    "Booking failed!",
                    "Error",
                    JOptionPane.ERROR_MESSAGE);
        }
    }

    public static void main(String[] args) {
        SwingUtilities.invokeLater(() -> new SeatLayout(1)); // test showId
    }
}
