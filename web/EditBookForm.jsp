<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1"/>
    <title>Edit Book</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/materialize/1.0.0/css/materialize.min.css" rel="stylesheet"/>
    <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet"/>
    <style>
        body {
            font-family: Roboto, Arial;
            background: #f5f5f5;
            padding-top: 50px;
        }
        .form-card {
            max-width: 600px;
            margin: auto;
            background: #fff;
            border-radius: 8px;
            box-shadow: 0px 4px 12px rgba(0,0,0,0.3);
            overflow: hidden;
        }
        .form-header {
            background: #06353d;
            color: #fff;
            text-align: center;
            padding: 15px;
            font-size: 1.4rem;
            font-weight: 600;
        }
        .form-body {
            padding: 25px;
        }
        .form-body label {
            font-weight: 500;
        }
    </style>
</head>
<body>

<div class="form-card">
    <div class="form-header">📚 Edit Book</div>
    <div class="form-body">
        <form action="${pageContext.request.contextPath}/UpdateBookServlet" method="post">
            <input type="hidden" name="book_id" value="${book_id}"/>

            <div class="input-field">
                <input id="book_name" type="text" name="book_name" value="${book_name}" required>
                <label for="book_name" class="active">Book Name</label>
            </div>

            <div class="input-field">
                <input id="book_author" type="text" name="book_author" value="${book_author}" required>
                <label for="book_author" class="active">Author</label>
            </div>

            <div class="input-field">
                <input id="book_quantity" type="number" name="book_quantity" value="${book_quantity}" required>
                <label for="book_quantity" class="active">Quantity</label>
            </div>

            <div class="input-field">
                <input id="book_pdf" type="text" name="book_pdf" value="${book_pdf}" required>
                <label for="book_pdf" class="active">PDF Link</label>
            </div>

            <div class="input-field">
                <input id="shelf_number" type="text" name="shelf_number" value="${shelf_number}" required>
                <label for="shelf_number" class="active">Shelf Number</label>
            </div>

            <button type="submit" class="btn green waves-effect">
                <i class="material-icons left">save</i> Update Book
            </button>
            <a href="AdminDashboard" class="btn grey waves-effect">
                <i class="material-icons left">cancel</i> Cancel
            </a>
        </form>
    </div>
</div>

<script src="https://cdnjs.cloudflare.com/ajax/libs/materialize/1.0.0/js/materialize.min.js"></script>
</body>
</html>
