package com.user;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.*;
import java.sql.*;

public class EditBookServlet extends HttpServlet {
    private static final String URL = "jdbc:mysql://localhost:3306/library_db";
    private static final String USER = "root";
    private static final String PASS = "Aziz.123";

    // ---- GET method (Edit form open karna) ----
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int bookId = Integer.parseInt(request.getParameter("book_id"));

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            try (Connection con = DriverManager.getConnection(URL, USER, PASS)) {
                String sql = "SELECT * FROM allbooks WHERE book_id=?";
                PreparedStatement ps = con.prepareStatement(sql);
                ps.setInt(1, bookId);
                ResultSet rs = ps.executeQuery();

                if (rs.next()) {
                    // attributes JSP me bhejne ke liye
                    request.setAttribute("book_id", rs.getInt("book_id"));
                    request.setAttribute("book_name", rs.getString("book_name"));
                    request.setAttribute("book_author", rs.getString("book_author"));
                    request.setAttribute("book_quantity", rs.getInt("book_quantity"));
                    request.setAttribute("book_pdf", rs.getString("book_pdf"));
                    request.setAttribute("shelf_number", rs.getString("shelf_number"));
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        RequestDispatcher rd = request.getRequestDispatcher("EditBookForm.jsp");
        rd.forward(request, response);
    }

    // ---- POST method (Update database) ----
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int bookId = Integer.parseInt(request.getParameter("book_id"));
        String name = request.getParameter("book_name");
        String author = request.getParameter("book_author");
        int quantity = Integer.parseInt(request.getParameter("book_quantity"));
        String pdf = request.getParameter("book_pdf");
        String shelf = request.getParameter("shelf_number");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            try (Connection con = DriverManager.getConnection(URL, USER, PASS)) {
                String sql = "UPDATE allbooks SET book_name=?, book_author=?, book_quantity=?, book_pdf=?, shelf_number=? WHERE book_id=?";
                PreparedStatement ps = con.prepareStatement(sql);
                ps.setString(1, name);
                ps.setString(2, author);
                ps.setInt(3, quantity);
                ps.setString(4, pdf);
                ps.setString(5, shelf);
                ps.setInt(6, bookId);

                ps.executeUpdate();
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        // ✅ update hone ke baad wapas dashboard par bhej do
        response.sendRedirect("AdminDashboard");
    }
}
