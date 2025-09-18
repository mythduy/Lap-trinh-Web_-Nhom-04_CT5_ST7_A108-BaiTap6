<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="Model.User" %>
<%
    User user = (User)request.getAttribute("user");
    if (user == null && session != null) user = (User)session.getAttribute("user");
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
    String roleName = "User";
    String homeUrl = request.getContextPath() + "/user/home";
    if (user.getRoleid() == 2) {
        roleName = "Manager";
        homeUrl = request.getContextPath() + "/manager/home";
    } else if (user.getRoleid() == 3) {
        roleName = "Admin";
        homeUrl = request.getContextPath() + "/admin/home";
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Profile</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css">
    <style>
        body {
            background: linear-gradient(135deg, #e0eafc 0%, #cfdef3 100%);
            min-height: 100vh;
        }
        .profile-card {
            background: #fff;
            border-radius: 18px;
            box-shadow: 0 8px 32px 0 rgba(31, 38, 135, 0.15);
            padding: 2.5rem 2rem 2rem 2rem;
            margin: 0 auto;
            max-width: 480px;
            margin-top: 40px;
        }
        .profile-img {
            width: 120px;
            height: 120px;
            object-fit: cover;
            border-radius: 50%;
            border: 3px solid #6c63ff;
            margin-bottom: 18px;
            background: #f8f9fa;
            box-shadow: 0 2px 8px rgba(108,99,255,0.08);
            transition: width 0.2s, height 0.2s;
        }
        @media (max-width: 600px) {
            .profile-card { padding: 1.2rem 0.5rem; }
            .profile-img { width: 90vw; height: 90vw; max-width: 200px; max-height: 200px; }
        }
        .form-label {
            color: #6c63ff;
            font-weight: 600;
        }
        .btn-primary {
            background: #6c63ff;
            border: none;
        }
        .btn-primary:hover {
            background: #5548c8;
        }
        .btn-secondary {
            background: #bdbdbd;
            border: none;
        }
        .btn-secondary:hover {
            background: #757575;
        }
        .alert {
            font-size: 1rem;
        }
        .back-link {
            text-align: right;
            margin-bottom: 10px;
        }
        .role-label {
            font-size: 1rem;
            color: #888;
            margin-bottom: 10px;
            text-align: center;
        }
    </style>
</head>
<body>
<div class="container">
    <div class="profile-card">
        <div class="back-link">
            <a href="<%= homeUrl %>" class="btn btn-secondary btn-sm"><i class="fa-solid fa-arrow-left"></i> Home</a>
        </div>
        <div class="text-center">
            <%
                String img = user.getImage();
                if(img != null && !img.isEmpty()) {
            %>
                <img src="<%= request.getContextPath() %>/uploads/<%= img %>" alt="Profile Image" class="profile-img mb-2">
            <% } else { %>
                <img src="https://via.placeholder.com/120x120?text=Avatar" class="profile-img mb-2" alt="No Image">
            <% } %>
            <h3 class="mb-1" style="color:#6c63ff;"><i class="fa-solid fa-user"></i> <%= user.getUsername() %></h3>
            <div class="role-label"><i class="fa-solid fa-user-shield"></i> <%= roleName %></div>
        </div>
        <% if(request.getAttribute("error") != null) { %>
            <div class="alert alert-danger mt-2"><i class="fa-solid fa-circle-exclamation"></i> <%= request.getAttribute("error") %></div>
        <% } %>
        <% if(request.getAttribute("success") != null) { %>
            <div class="alert alert-success mt-2"><i class="fa-solid fa-circle-check"></i> <%= request.getAttribute("success") %></div>
        <% } %>
        <form action="<%= request.getContextPath() %>/profile" method="post" enctype="multipart/form-data" class="mt-3">
            <div class="mb-3">
                <label class="form-label"><i class="fa-solid fa-user"></i> Username</label>
                <input type="text" class="form-control" value="<%= user.getUsername() %>" disabled>
            </div>
            <div class="mb-3">
                <label class="form-label"><i class="fa-solid fa-envelope"></i> Email</label>
                <input type="email" class="form-control" value="<%= user.getEmail() %>" disabled>
            </div>
            <div class="mb-3">
                <label class="form-label"><i class="fa-solid fa-id-card"></i> Full Name</label>
                <input type="text" class="form-control" name="fullname" value="<%= user.getFullname() != null ? user.getFullname() : "" %>">
            </div>
            <div class="mb-3">
                <label class="form-label"><i class="fa-solid fa-phone"></i> Phone</label>
                <input type="text" class="form-control" name="phone" value="<%= user.getPhone() != null ? user.getPhone() : "" %>">
            </div>
            <div class="mb-3">
                <label class="form-label"><i class="fa-solid fa-image"></i> Profile Image</label>
                <input type="file" class="form-control" name="image" accept="image/*">
            </div>
            <div class="d-grid gap-2">
                <button type="submit" class="btn btn-primary"><i class="fa-solid fa-floppy-disk"></i> Update Profile</button>
            </div>
        </form>
    </div>
</div>
</body>
</html>