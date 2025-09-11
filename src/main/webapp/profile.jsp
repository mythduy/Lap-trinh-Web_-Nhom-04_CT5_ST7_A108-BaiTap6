<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="Model.User" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Profile</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
<div class="container mt-5" style="max-width:500px;">
    <h2 class="mb-4">Profile</h2>
    <% if(request.getAttribute("error") != null) { %>
        <div class="alert alert-danger"><%= request.getAttribute("error") %></div>
    <% } %>
    <% if(request.getAttribute("success") != null) { %>
        <div class="alert alert-success"><%= request.getAttribute("success") %></div>
    <% } %>
    <form action="profile" method="post" enctype="multipart/form-data">
        <div class="mb-3">
            <label class="form-label">Username</label>
            <input type="text" class="form-control" value="<%= ((User)request.getAttribute("user")).getUsername() %>" disabled>
        </div>
        <div class="mb-3">
            <label class="form-label">Email</label>
            <input type="email" class="form-control" value="<%= ((User)request.getAttribute("user")).getEmail() %>" disabled>
        </div>
        <div class="mb-3">
            <label class="form-label">Full Name</label>
            <input type="text" class="form-control" name="fullname" value="<%= ((User)request.getAttribute("user")).getFullname() != null ? ((User)request.getAttribute("user")).getFullname() : "" %>">
        </div>
        <div class="mb-3">
            <label class="form-label">Phone</label>
            <input type="text" class="form-control" name="phone" value="<%= ((User)request.getAttribute("user")).getPhone() != null ? ((User)request.getAttribute("user")).getPhone() : "" %>">
        </div>
        <div class="mb-3">
            <label class="form-label">Profile Image</label><br>
            <% String img = ((User)request.getAttribute("user")).getImage(); %>
            <% if(img != null && !img.isEmpty()) { %>
                <img src="uploads/<%= img %>" alt="Profile Image" style="max-width:100px;max-height:100px;"><br>
            <% } %>
            <input type="file" class="form-control" name="image">
        </div>
        <button type="submit" class="btn btn-primary">Update Profile</button>
    </form>
</div>
</body>
</html>