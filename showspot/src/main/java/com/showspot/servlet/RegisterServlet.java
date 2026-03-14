package com.showspot.servlet;



import java.io.IOException;

import jakarta.servlet.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.showspot.dao.UserDAO;
import com.showspot.model.User;
import com.showspot.util.EmailUtil;
import com.showspot.util.OTPUtil;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String name = req.getParameter("name");
        String email = req.getParameter("email");
        String password = req.getParameter("password");

        // Save user with is_verified = false
        User user = new User();
        user.setName(name);
        user.setEmail(email);
        user.setPassword(password);
        user.setVerified(false);

        UserDAO userDAO = new UserDAO();
		userDAO.registerUser(user);
		String email1 = req.getParameter("email");

		
        // Generate OTP
		String otp = OTPUtil.generateOTP();

		boolean mailSent = EmailUtil.sendOTPEmail(email1, otp);

		if (!mailSent) {
		    resp.sendRedirect("register.jsp?error=emailnotexist");
		    return;
		}

        HttpSession session = req.getSession();
        session.setAttribute("otp", otp);
        session.setAttribute("email", email1);
        session.setAttribute("otpTime", System.currentTimeMillis());

        // Send OTP email
        EmailUtil.sendOTPEmail(email1, otp);

        resp.sendRedirect("VerifyOtp.jsp");
        
    }
}
