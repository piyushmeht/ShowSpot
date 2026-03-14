package com.showspot.servlet;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

import com.showspot.dao.*;
import com.showspot.model.*;
import com.showspot.util.EmailUtil;

@WebServlet("/bookSeat")
public class BookSeatServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        // ✅ CHECK LOGIN
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        User user = (User) session.getAttribute("user");

        int showId = Integer.parseInt(req.getParameter("showId"));
        String[] seatIds = req.getParameterValues("seatIds");
        String paymentMethod = req.getParameter("method");

        double totalAmount = 0;
        StringBuilder seatsBuilder = new StringBuilder();

        // ✅ BOOK SEATS
        for (String id : seatIds) {
            int seatId = Integer.parseInt(id);

            if (SeatDAO.isSeatAvailable(seatId)) {
                Seat seat = SeatDAO.getSeatById(seatId);
                SeatDAO.bookSeat(seatId);

                totalAmount += seat.getPrice();
                seatsBuilder.append(seat.getSeatNumber()).append(", ");
            }
        }

        String seatNumbers = seatsBuilder.toString().replaceAll(", $", "");

        // ✅ SAVE BOOKING
        BookingDAO.addBooking(
                user.getEmail(),
                showId,
                seatNumbers,
                totalAmount
        );

        // ✅ SAVE PAYMENT
        Payment payment = new Payment();
        payment.setUserId(user.getId());
        payment.setAmount(totalAmount);
        payment.setPaymentMethod(paymentMethod);
        payment.setPaymentStatus("SUCCESS");
        new PaymentDAO().savePayment(payment);
        String seats = req.getParameter("selectedSeats");
        String amount = req.getParameter("totalAmount");
        String email = (String) session.getAttribute("email");
        System.out.println("Seats: " + seats);
        System.out.println("Amount: " + amount);
        // ✅ GET SHOW DETAILS (NULL SAFE)
        Show show = ShowDAO.getShowById(showId);

        String showName = "N/A";
        String venue = "N/A";

        if (show != null) {
            showName = show.getShowName();
            venue = show.getVenueName();
        }

        // ✅ SEND EMAIL
        EmailUtil.sendTicketEmail(
                user.getEmail(),
                seatNumbers,
                totalAmount,
                showName,
                venue
        );

        resp.sendRedirect("paymentSuccess.jsp");
    }
}
