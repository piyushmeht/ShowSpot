package com.showspot.servlet;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

import com.showspot.dao.UserDAO;

@WebServlet("/verifyOTP")
public class VerifyOTPServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String enteredOtp = req.getParameter("otp");

        HttpSession session = req.getSession(false);

        if (session == null) {
            resp.sendRedirect("register.jsp");
            return;
        }

        String sessionOtp = (String) session.getAttribute("otp");
        String email = (String) session.getAttribute("email");
        long otpTime = (long) session.getAttribute("otpTime");

        // Expiry check (5 minutes)
        if (System.currentTimeMillis() - otpTime > 300000) {
            resp.sendRedirect("VerifyOtp.jsp?error=expired");
            return;
        }

        if (enteredOtp.equals(sessionOtp)) {

            // Mark user verified in DB
            UserDAO.verifyUser(email);

            session.removeAttribute("otp");

            // On success, go to login page with a flag
            resp.sendRedirect("login.jsp?verified=true");

        } else {
            // On invalid OTP, stay on OTP screen with error message
            resp.sendRedirect("VerifyOtp.jsp?error=invalid");
        }
        System.out.println("Session OTP: " + sessionOtp);
        System.out.println("Entered OTP: " + enteredOtp);
        System.out.println("Session Email: " + email);
    }
    
}
