package com.showspot.servlet;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

import com.showspot.util.OTPUtil;
import com.showspot.util.EmailUtil;

@WebServlet("/sendOTP")
public class SendOTPServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String email = req.getParameter("email");

        // Generate OTP
        String otp = OTPUtil.generateOTP();

        // Save OTP in session
        HttpSession session = req.getSession();
        session.setAttribute("otp", otp);
        session.setAttribute("email", email);

        // Send Email
        EmailUtil.sendOTPEmail(email, otp);

        // Redirect to OTP verification page (case must match JSP file name)
        resp.sendRedirect("VerifyOtp.jsp");
    }
}

