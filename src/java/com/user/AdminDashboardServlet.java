package com.user;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;
import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

//@WebServlet("/AdminDashboardServlet")
public class AdminDashboardServlet extends HttpServlet {

    private static final String URL = "jdbc:mysql://localhost:3306/library_db";
    private static final String USER = "root";
    private static final String PASS = "Aziz.123";

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<Book> books = new ArrayList<>();

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            try (Connection con = DriverManager.getConnection(URL, USER, PASS)) {

                String sql = "SELECT book_id, book_name, book_author, book_quantity, book_pdf, shelf_number FROM allbooks";
                PreparedStatement ps = con.prepareStatement(sql);
                ResultSet rs = ps.executeQuery();

                while (rs.next()) {
                    Book book = new Book(
                            rs.getInt("book_id"),
                            rs.getString("book_name"),
                            rs.getString("book_author"),
                            rs.getInt("book_quantity"),
                            rs.getString("book_pdf"),
                            rs.getString("shelf_number")
                    );
                    books.add(book);
                }

                // Session me store kare
                HttpSession session = request.getSession();
                session.setAttribute("books", books);
                session.setAttribute("books_count", books.size());

            }
        } catch (Exception e) {
            e.printStackTrace();
            request.getSession().setAttribute("books_error", "Database error: " + e.getMessage());
        }

        // JSP ko forward kare
        RequestDispatcher rd = request.getRequestDispatcher("AdminPanel.jsp");
        rd.forward(request, response);
    }
}
