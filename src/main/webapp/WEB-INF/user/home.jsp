<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="Model.Category" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>User Home - Category List</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background-color: #f8f9fa;
        }
        .container {
            background-color: #ffffff;
            padding: 2rem;
            border-radius: 0.5rem;
            box-shadow: 0 0 1rem rgba(0, 0, 0, 0.1);
        }
        h2 {
            margin-bottom: 1.5rem;
            font-size: 2rem;
            color: #343a40;
        }
        table {
            margin-top: 1rem;
        }
        th {
            background-color: #007bff;
            color: white;
        }
        tr:hover {
            background-color: #f1f1f1;
        }
    </style>
</head>
<body>
<div class="container mt-5">
    <h2>All Categories (User)</h2>
    <form action="<%= request.getContextPath() %>/user/category" method="post" class="mb-3 d-flex">
        <input type="hidden" name="action" value="create">
        <input type="text" name="name" class="form-control me-2" placeholder="New Category Name" required>
        <button type="submit" class="btn btn-success">Add Category</button>
    </form>
    <table class="table table-bordered table-hover mt-3">
        <thead>
            <tr>
                <th>ID</th>
                <th>Name</th>
                <th>User ID</th>
            </tr>
        </thead>
        <tbody>
        <%
            List<Category> categories = (List<Category>) request.getAttribute("categories");
            if (categories != null && !categories.isEmpty()) {
                for (Category c : categories) {
        %>
            <tr>
                <td><%= c.getId() %></td>
                <td><%= c.getName() %></td>
                <td><%= c.getUserid() %></td>
            </tr>
        <%
                }
            } else {
        %>
            <tr>
                <td colspan="3" class="text-center">No categories found.</td>
            </tr>
        <%
            }
        %>
        </tbody>
    </table>
</div>
</body>
</html>
