package com.user;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;

//@WebServlet("/UpdateBookServlet")
public class UpdateBookServlet extends HttpServlet {

    private static final String URL = "jdbc:mysql://localhost:3306/library_db";
    private static final String USER = "root";
    private static final String PASS = "Aziz.123";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String idStr = request.getParameter("book_id");
        if(idStr == null || idStr.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/AdminDashboard");
            return;
        }

        int bookId = Integer.parseInt(idStr);
        String name = request.getParameter("book_name");
        String author = request.getParameter("book_author");
        String pdf = request.getParameter("book_pdf");
        String shelf = request.getParameter("shelf_number");
        int quantity = Integer.parseInt(request.getParameter("book_quantity"));

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            try(Connection con = DriverManager.getConnection(URL, USER, PASS)) {
                String sql = "UPDATE allbooks SET book_name=?, book_author=?, book_quantity=?, book_pdf=?, shelf_number=? WHERE book_id=?";
                PreparedStatement ps = con.prepareStatement(sql);
                ps.setString(1, name);
                ps.setString(2, author);
                ps.setInt(3, quantity);
                ps.setString(4, pdf);
                ps.setString(5, shelf);
                ps.setInt(6, bookId);

                int rows = ps.executeUpdate();
                System.out.println("Rows updated: " + rows); // Debug
            }
        } catch(Exception e) {
            e.printStackTrace();
        }

        // Redirect to AdminPanel after update
        response.sendRedirect(request.getContextPath() + "/AdminDashboard");
    }
}
