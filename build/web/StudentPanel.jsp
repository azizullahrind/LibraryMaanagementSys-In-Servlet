<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="utf-8"/>
  <meta name="viewport" content="width=device-width,initial-scale=1"/>
  <title>Student Panel - Books</title>
  <link href="https://cdnjs.cloudflare.com/ajax/libs/materialize/1.0.0/css/materialize.min.css" rel="stylesheet"/>
  <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet"/>
  <style>
    body{
      margin:0; font-family:Roboto,Arial;
      background:#f4f6f9; color:#333;
    }
    .sidebar {
      width:220px; background:#06233a; padding:20px; 
      position:fixed; left:0; top:0; bottom:0; 
      box-shadow:2px 0 12px rgba(0,0,0,0.2);
    }
    .sidebar .logo{font-size:1.3rem; font-weight:700; margin-bottom:22px; color:#ffeb3b}
    .sidebar a{display:block;color:#cfe8ff;padding:12px;border-radius:8px;margin-bottom:6px;text-decoration:none}
    .sidebar a:hover{background:rgba(255,255,255,0.08)}
    .sidebar a.active{background:#1565c0;color:#fff}
    .content { margin-left:240px; padding:28px; }
    table.striped>tbody>tr:nth-child(odd){background:#f2f6fc}
    th{background:#1565c0;color:#fff}
  </style>
</head>
<body>
  <!-- Sidebar -->
  <aside class="sidebar">
    <div class="logo">Library System</div>
    <a href="#" class="active"><i class="material-icons left">book</i>Books</a>
    <a href="#"><i class="material-icons left">info</i>About</a>
    <a href="#"><i class="material-icons left">search</i>Search</a>
    <a href="#"><i class="material-icons left">contact_mail</i>Contact</a>
    <a href="#"><i class="material-icons left">school</i>Free Courses</a>
  </aside>

  <!-- Content -->
  <main class="content">
    <h4>Available Books</h4>
    <table class="striped highlight responsive-table">
      <thead>
        <tr>
          <th>ID</th>
          <th>Book Title</th>
          <th>Author</th>
          <th>Download</th>
        </tr>
      </thead>
      <tbody>
        <%
          Connection con = null;
          Statement st = null;
          ResultSet rs = null;
          try {
              Class.forName("com.mysql.cj.jdbc.Driver");
              con = DriverManager.getConnection("jdbc:mysql://localhost:3306/library_db","root","Aziz.123"); 
              st = con.createStatement();
              rs = st.executeQuery("SELECT book_id, book_name, book_author, book_pdf FROM allbooks");
              while(rs.next()){
        %>
        <tr>
          <td><%= rs.getInt("book_id") %></td>
          <td><%= rs.getString("book_name") %></td>
          <td><%= rs.getString("book_author") %></td>
          <td><a href="<%= rs.getString("book_pdf") %>" target="_blank" class="btn-small blue">Download</a></td>
        </tr>
        <%
              }
          } catch(Exception e){
              out.println("<tr><td colspan='4'>Error: "+ e.getMessage() +"</td></tr>");
          } finally {
              if(rs!=null) try{rs.close();}catch(Exception ex){}
              if(st!=null) try{st.close();}catch(Exception ex){}
              if(con!=null) try{con.close();}catch(Exception ex){}
          }
        %>
      </tbody>
    </table>
  </main>

  <script src="https://cdnjs.cloudflare.com/ajax/libs/materialize/1.0.0/js/materialize.min.js"></script>
</body>
</html>
