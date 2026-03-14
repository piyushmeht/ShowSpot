package com.showspot.servlet;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

import com.showspot.dao.UserDAO;
import com.showspot.model.User;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        UserDAO dao = new UserDAO();
        User user = UserDAO.login(email, password);

        if (user == null) {
            response.sendRedirect("login.jsp?error=invalid");
            return;
        }

        if (!user.isVerified()) {
            response.sendRedirect("login.jsp?error=notverified");
            return;
        }

        // login success
        HttpSession session = request.getSession();
        session.setAttribute("user", user);
        response.sendRedirect("userDashboard.jsp");
        
}

        
    }


