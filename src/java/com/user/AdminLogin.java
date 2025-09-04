package com.user;
import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.sql.*;
import javax.servlet.annotation.MultipartConfig;

@MultipartConfig
public class AdminLogin extends HttpServlet {
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {

            String user = request.getParameter("username");  // from form
            String pass = request.getParameter("password");  // from form

            boolean loginSuccess = false;

            try {
                // load driver
                Class.forName("com.mysql.cj.jdbc.Driver");
                // creating connection
                String url="jdbc:mysql://localhost:3306/library_db";
                String username="root";
                String pasword="Aziz.123";
                Connection con = DriverManager.getConnection(url,username,pasword);

                String sql = "SELECT email,password FROM admins WHERE email=? AND password=?";
                PreparedStatement pst = con.prepareStatement(sql);
                pst.setString(1, user);
                pst.setString(2, pass);
                ResultSet rs = pst.executeQuery();

                if (rs.next()) {
                    loginSuccess = true;
                }

                if(loginSuccess) {
                    // ✅ Add session for login
                    HttpSession session = request.getSession();
                    session.setAttribute("admin_logged_in", true);
                    session.setMaxInactiveInterval(30*60); // session 30 minutes

                    response.sendRedirect("AdminDashboard");
                } else {
                    response.sendRedirect("AdminLogin.jsp?error=Invalid credentials");
                }

                con.close();

            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }
}
