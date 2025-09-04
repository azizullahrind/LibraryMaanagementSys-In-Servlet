package com.user;

import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;

public class DeleteBookServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {
        
        int id = Integer.parseInt(request.getParameter("id"));
        
        try (Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/library_db", "root", "Aziz.123")) {
            
            PreparedStatement ps = con.prepareStatement("DELETE FROM allbooks WHERE book_id=?");
            ps.setInt(1, id);
           int rows = ps.executeUpdate();
            if(rows > 0) {
                // Delete ke baad dashboard reload
                response.sendRedirect("AdminDashboard?show=books");
            } else {
                response.sendRedirect("AdminPanel.jsp?error=deleteFailed");
            } // reload list
        } catch(Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        }
    }
}
