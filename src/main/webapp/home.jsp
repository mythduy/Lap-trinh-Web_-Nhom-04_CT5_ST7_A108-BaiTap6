<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="Model.User" %>
<%
    if (session == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Home</title>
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
            max-width: 420px;
            transition: box-shadow 0.2s;
        }
        .profile-card:hover {
            box-shadow: 0 12px 40px 0 rgba(31, 38, 135, 0.22);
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
        }
        .info-label {
            font-weight: 600;
            color: #6c63ff;
            margin-right: 6px;
        }
        .profile-info {
            font-size: 1.08rem;
            margin-bottom: 8px;
            display: flex;
            align-items: center;
        }
        .btn-primary {
            background: #6c63ff;
            border: none;
        }
        .btn-primary:hover {
            background: #5548c8;
        }
        .btn-danger {
            background: #ff6363;
            border: none;
        }
        .btn-danger:hover {
            background: #d32f2f;
        }
        .icon {
            margin-right: 8px;
            color: #6c63ff;
        }
    </style>
</head>
<body>
<div class="container d-flex align-items-center justify-content-center" style="min-height:100vh;">
    <div class="profile-card">
        <div class="text-center">
            <% if(user.getImage() != null && !user.getImage().isEmpty()) { %>
                <img src="uploads/<%= user.getImage() %>" alt="Profile Image" class="profile-img mb-3">
            <% } else { %>
                <img src="https://via.placeholder.com/120x120?text=Avatar" class="profile-img mb-3" alt="No Image">
            <% } %>
            <h3 class="mb-3" style="color:#6c63ff;"><i class="fa-solid fa-user"></i> Xin chào, <%= user.getUsername() %>!</h3>
        </div>
        <div class="profile-info"><span class="icon"><i class="fa-solid fa-envelope"></i></span><span class="info-label">Email:</span> <%= user.getEmail() %></div>
        <div class="profile-info"><span class="icon"><i class="fa-solid fa-id-card"></i></span><span class="info-label">Full Name:</span> <%= user.getFullname() != null ? user.getFullname() : "" %></div>
        <div class="profile-info"><span class="icon"><i class="fa-solid fa-phone"></i></span><span class="info-label">Phone:</span> <%= user.getPhone() != null ? user.getPhone() : "" %></div>
        <div class="d-flex justify-content-between mt-4">
            <a href="profile" class="btn btn-primary px-4"><i class="fa-solid fa-pen-to-square"></i> Edit Profile</a>
            <a href="logout" class="btn btn-danger px-4"><i class="fa-solid fa-right-from-bracket"></i> Logout</a>
        </div>
    </div>
</div>
</body>
</html>
