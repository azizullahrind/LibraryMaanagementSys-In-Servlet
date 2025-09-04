package com.user;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;

public class InsertBookServlet extends HttpServlet {

    private static final String URL = "jdbc:mysql://localhost:3306/library_db";
    private static final String USER = "root";
    private static final String PASS = "Aziz.123";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("book_name");
        String author = request.getParameter("book_author");
        String quantityStr = request.getParameter("book_quantity");
        String pdf = request.getParameter("book_pdf");
        String shelf = request.getParameter("shelf_number");

        if(name == null || author == null || quantityStr == null || pdf == null || shelf == null
                || name.isEmpty() || author.isEmpty() || quantityStr.isEmpty() || pdf.isEmpty() || shelf.isEmpty()) {
            response.sendRedirect("AdminPanel.jsp?error=emptyFields");
            return;
        }

        int quantity = 0;
        try {
            quantity = Integer.parseInt(quantityStr);
        } catch(NumberFormatException e) {
            response.sendRedirect("AdminPanel.jsp?error=invalidQuantity");
            return;
        }

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            try(Connection con = DriverManager.getConnection(URL, USER, PASS)) {

                String sql = "INSERT INTO allbooks (book_name, book_author, book_quantity, book_pdf, shelf_number) VALUES (?, ?, ?, ?, ?)";
                PreparedStatement ps = con.prepareStatement(sql);
                ps.setString(1, name);
                ps.setString(2, author);
                ps.setInt(3, quantity);
                ps.setString(4, pdf);
                ps.setString(5, shelf);

                ps.executeUpdate();

                // ✅ Insert ke baad AdminDashboardServlet ko redirect karen
                response.sendRedirect("AdminDashboard");

            }
        } catch(Exception e) {
            e.printStackTrace();
            throw new ServletException("Database insert error", e);
        }
    }
}
