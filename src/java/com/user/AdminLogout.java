package com.user;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

public class AdminLogout extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // ✅ Session ko invalidate karen
        HttpSession session = request.getSession(false); // false: agar session exist nahi karta to null
        if (session != null) {
            session.invalidate();
        }

        // ✅ Login page ya home page par redirect karen
        response.sendRedirect("Home.jsp"); // aapka home page
    }
}
