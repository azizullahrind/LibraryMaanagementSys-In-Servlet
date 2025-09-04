package com.user;
import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.sql.*;
import javax.servlet.RequestDispatcher;
import javax.servlet.annotation.MultipartConfig;

@MultipartConfig
public class StudentLogin extends HttpServlet {
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            /* TODO output your page here. You may use following sample code. */
//            out.println("<!DOCTYPE html>");
//            out.println("<html>");
//            out.println("<head>");
//            out.println("<title>Servlet Register</title>");            
//            out.println("</head>");
//            out.println("<body>");
//            out.println("<h1>Servlet Register</h1>");
//            //getting all the values of request parameters
             String user = request.getParameter("username");  // from form
             String pass = request.getParameter("password");  // from form
              //out.println(user);
              //out.println(pass);     

        boolean loginSuccess = false;

        try {
           //load driver
            Class.forName("com.mysql.cj.jdbc.Driver");
            //creating connection
            String url="jdbc:mysql://localhost:3306/library_db";
            String username="root";
            String pasword="Aziz.123";
            Connection con=DriverManager.getConnection(url,username,pasword);
            // 3. SQL query → check directly with WHERE
            String sql = "SELECT email,password FROM students WHERE email=? AND password=?";
            PreparedStatement pst = con.prepareStatement(sql);
            pst.setString(1, user);
            pst.setString(2, pass);
            ResultSet rs = pst.executeQuery();

            if (rs.next()) {
                // ✅ Found a match → login success
                
                loginSuccess = true;
                
            }
            

            // 4. Redirect based on result
            if (loginSuccess) {
                RequestDispatcher rd=request.getRequestDispatcher("StudentPanel.jsp");
            rd.include(request, response);
            } else {
                 RequestDispatcher rd=request.getRequestDispatcher("StudentLogin.jsp");
            rd.include(request, response);
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }
     
//            out.println("</body>");
//          out.println("</html>");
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
    }// </editor-fold>
}
















