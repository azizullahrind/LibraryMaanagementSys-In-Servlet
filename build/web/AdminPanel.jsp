<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" session="true"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%
response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
response.setHeader("Pragma", "no-cache");
response.setDateHeader("Expires", 0);

if (session == null || session.getAttribute("admin_logged_in") == null) {
    response.sendRedirect("AdminLogin.jsp");
    return;
}
%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="utf-8"/>
  <meta name="viewport" content="width=device-width,initial-scale=1"/>
  <title>Admin - Dashboard</title>
  <link href="https://cdnjs.cloudflare.com/ajax/libs/materialize/1.0.0/css/materialize.min.css" rel="stylesheet"/>
  <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet"/>
  <style>
    html,body{height:100%;margin:0;font-family:Roboto,Arial}
    body{ background:url('https://library.nust.edu.pk/wp-content/uploads/2020/05/IMG_7057-EDIT.jpg') center/cover fixed; display:flex; min-height:100vh; color:#fff; }
    .sidebar { width:220px; background:rgba(6,35,58,0.88); padding:20px; box-shadow:2px 0 12px rgba(0,0,0,0.4); position:fixed; left:0; top:0; bottom:0; }
    .sidebar .logo{font-size:1.2rem; font-weight:700; margin-bottom:18px; color:#ffeb3b}
    .sidebar a{display:block;color:#cfe8ff;padding:10px;border-radius:8px}
    .sidebar a:hover{background:rgba(255,255,255,0.08)}
    .content { margin-left:240px; padding:28px; flex:1; }
    .hidden { display:none; }

    .form-card {
      max-width: 600px;
      margin: 30px auto;
      background: rgba(255,255,255,0.95);
      border-radius: 10px;
      box-shadow: 0px 4px 14px rgba(0,0,0,0.3);
      overflow: hidden;
    }
    .form-header {
      background: #06353d;
      color: #fff;
      padding: 15px;
      text-align: center;
      font-size: 1.3rem;
      font-weight: 600;
    }
    .form-body {
      padding: 25px;
      color: #333;
    }
    .form-body label {
      color: #06353d;
      font-weight: 500;
    }
    table.striped {
    background-color: #f4f6f8; /* Light grey / off-white, professional look */
    color: #212121;             /* Dark text for readability */
    border-radius: 8px;
    overflow: hidden;
    }

    table.striped th {
        background-color: #e0e0e0;  /* Slightly darker grey for header */
        color: #212121;             /* Dark header text */
        font-weight: 600;
    }

    table.striped td a {
        color: #1a73e8; /* Blue links, stands out on grey background */
        text-decoration: none;
    }

    table.striped td a:hover {
        text-decoration: underline;
    }

  </style>
</head>
<body>
  <aside class="sidebar">
    <div class="logo">Admin Dashboard</div>
    <a href="#" onclick="showSection('books')"><i class="material-icons left">menu_book</i>Available Books</a>
    <a href="#" onclick="showSection('addForm')"><i class="material-icons left">library_add</i>Add New Book</a>
    <a  href="${pageContext.request.contextPath}/AdminLogout"><i class="material-icons left">exit_to_app</i>Logout</a>
  </aside>

  <main class="content">

    <!-- Add New Book Form -->
    <div id="addForm" class="hidden">
      <div class="form-card">
        <div class="form-header">📚 Add New Book</div>
        <div class="form-body">
          <form action="${pageContext.request.contextPath}/InsertBookServlet" method="post">
            <div class="input-field">
                <input id="book_name" type="text" name="book_name" required>
                <label for="book_name">Book Name</label>
            </div>
            <div class="input-field">
                <input id="book_author" type="text" name="book_author" required>
                <label for="book_author">Book Author</label>
            </div>
            <div class="input-field">
                <input id="book_quantity" type="number" name="book_quantity" required>
                <label for="book_quantity">Book Quantity</label>
            </div>
            <div class="input-field">
                <input id="book_pdf" type="text" name="book_pdf" required>
                <label for="book_pdf">Book PDF Link</label>
            </div>
            <div class="input-field">
                <input id="shelf_number" type="text" name="shelf_number" required>
                <label for="shelf_number">Shelf Number</label>
            </div>
            <button type="submit" class="btn green">
                <i class="material-icons left">save</i> Save Book
            </button>
            <button type="button" class="btn grey" onclick="showSection('books')">
                <i class="material-icons left">cancel</i> Cancel
            </button>
          </form>
        </div>
      </div>
    </div>

    <!-- Books Table -->
    <div id="books">
      <c:if test="${not empty sessionScope.books_count}">
        <div style="margin-bottom:12px;color:#1565c0"><strong>Total Books:</strong> ${sessionScope.books_count}</div>
        <%
           session.removeAttribute("books_count");
        %>
      </c:if>

      <table class="striped highlight responsive-table" style="width:100%; background: #f4f6f8;
             ; border-radius:8px; overflow:hidden;">
        <thead>
          <tr>
            <th>#</th>
            <th>Book Name</th>
            <th>Author</th>
            <th>Quantity</th>
            <th>PDF Link</th>
            <th>Shelf No.</th>
            <th class="right-align">Actions</th>
          </tr>
        </thead>
        <tbody>
          <c:choose>
            <c:when test="${not empty sessionScope.books}">
              <c:forEach var="b" items="${sessionScope.books}" varStatus="s">
                <tr>
                  <td>${s.index + 1}</td>
                  <td>${b.bookName}</td>
                  <td>${b.bookAuthor}</td>
                  <td>${b.bookQuantity}</td>
                  <td><a href="${b.bookPdf}" target="_blank">Open PDF</a></td>
                  <td>${b.shelfNumber}</td>
                  <td class="right-align ops">
                    <form action="${pageContext.request.contextPath}/EditBookServlet" method="get" style="display:inline;">
                      <input type="hidden" name="book_id" value="${b.bookId}"/>
                      <button type="submit" class="btn-small blue darken-2 waves-effect">
                        <i class="material-icons">edit</i> Edit
                      </button>
                    </form>
                    <form action="${pageContext.request.contextPath}/DeleteBookServlet" method="post" style="display:inline;" 
                          onsubmit="return confirm('Are you sure you want to delete this book?');">
                      <input type="hidden" name="id" value="${b.bookId}"/>
                      <button type="submit" class="btn-small red darken-2 waves-effect">
                        <i class="material-icons">delete</i> Delete
                      </button>
                    </form>
                  </td>
                </tr>
              </c:forEach>
            </c:when>
            <c:otherwise>
              <tr><td colspan="7" class="center-align grey-text">No books found.</td></tr>
            </c:otherwise>
          </c:choose>
        </tbody>
      </table>
    </div>
  </main>

  <script>
    function showSection(id) {
      document.getElementById("books").classList.add("hidden");
      document.getElementById("addForm").classList.add("hidden");
      document.getElementById(id).classList.remove("hidden");
    }
  </script>
  <script src="https://cdnjs.cloudflare.com/ajax/libs/materialize/1.0.0/js/materialize.min.js"></script>
</body>
</html>
