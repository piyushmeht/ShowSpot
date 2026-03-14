package com.showspot.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

import com.showspot.dao.BookingDAO;
import com.showspot.dao.PaymentDAO;
import com.showspot.dao.SeatDAO;
import com.showspot.model.Payment;
import com.showspot.model.Seat;
import com.showspot.model.User;

@WebServlet("/PaymentServlet")
public class PaymentServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String amount = req.getParameter("amount");
        String method = req.getParameter("method");

        if (amount == null || method == null) {
            resp.sendRedirect("payment.jsp");
            return;
        }

        // MOCK PAYMENT SUCCESS
        req.setAttribute("paymentStatus", "SUCCESS");

        // Forward to booking AFTER payment
        req.getRequestDispatcher("bookSeat").forward(req, resp);
    }
}
