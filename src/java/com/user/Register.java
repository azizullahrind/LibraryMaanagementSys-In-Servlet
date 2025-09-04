package com.user;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.sql.*;
import javax.servlet.RequestDispatcher;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.http.Part;
@MultipartConfig
public class Register extends HttpServlet {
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
            String firstName=request.getParameter("fname");
            String lastName=request.getParameter("lname");
            String email=request.getParameter("email");
            String password=request.getParameter("password");
            String usertype=request.getParameter("role");
            Part part=request.getPart("image");// images are fatched by getPart not getParameter
            String filename=part.getSubmittedFileName();
//            out.println(firstName);
//            out.println(lastName);
//            out.println(email);
//            out.println(password);
//            out.println(usertype);
//            out.println(filename);
//            
            
//connection with Database
            try{
            //load driver
            Class.forName("com.mysql.cj.jdbc.Driver");
            //creating connection
            String url="jdbc:mysql://localhost:3306/library_db";
            String username="root";
            String pasword="Aziz.123";
            Connection con=DriverManager.getConnection(url,username,pasword);
            if(con.isClosed())
            {
               //out.print("connection is closed");
            }
            else {
               //out.println("connection created........");
               String q;
               if ("admin".equalsIgnoreCase(usertype)) {
                 q="INSERT INTO admins(name,lname,email, password,image) VALUES (?,?,?,?,?)";
               }
               else{
                q="INSERT INTO students(name,lname,email, password,image) VALUES (?,?,?,?,?)";    
               }
               PreparedStatement stmt=con.prepareStatement(q);
               stmt.setString(1,firstName);
               stmt.setString(2,lastName);
               stmt.setString(3,email);
               stmt.setString(4,password);
               stmt.setString(5,filename);
               stmt.executeUpdate();
  con.close();
            // IMPORTANT: do not write to response before forwarding
            // (no out.println(...) before this point)

               

              // out.println("<h2>Inserted..........</h2>");
              
            //Upload files or image in server
                InputStream is=part.getInputStream();
                byte []data=new byte[is.available()];
                is.read(data);
                String path=request.getRealPath("/")+"img"+"/"+File.separator+filename;
                FileOutputStream fos=new FileOutputStream(path);
                fos.write(data);
                fos.close();
                 if ("admin".equalsIgnoreCase(usertype)) {
                    request.getRequestDispatcher("AdminLogin.jsp").forward(request, response);
                    return;
                } else if ("student".equalsIgnoreCase(usertype)) {
                    request.getRequestDispatcher("StudentLogin.jsp").forward(request, response);
                    return;
                } else {
                    // unknown or missing role -> back to signup (maybe with an error)
                    request.setAttribute("roleError", "Please choose a valid role.");
                    request.getRequestDispatcher("Signup.jsp").forward(request, response);
                    return;
                }
            }
        }catch(Exception e){
            e.printStackTrace();
        }
 
            out.println("</body>");
            out.println("</html>");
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
