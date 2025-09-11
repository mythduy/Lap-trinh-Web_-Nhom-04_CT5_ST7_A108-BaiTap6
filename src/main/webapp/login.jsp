<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Login Page</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css">
    <style>
        body {
            background: linear-gradient(135deg, #e0eafc 0%, #cfdef3 100%);
            min-height: 100vh;
        }
        .login-card {
            background: #fff;
            border-radius: 18px;
            box-shadow: 0 8px 32px 0 rgba(31, 38, 135, 0.15);
            padding: 2.5rem 2rem 2rem 2rem;
            margin: 0 auto;
            max-width: 400px;
        }
        .login-card h2 {
            color: #6c63ff;
            margin-bottom: 1.5rem;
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
        .error-message {
            color: #d32f2f;
            text-align: center;
        }
        .success-message {
            color: #388e3c;
            text-align: center;
        }
        .register-link, .forgot-link {
            text-align: center;
            margin-top: 15px;
        }
    </style>
</head>
<body>
<div class="container d-flex align-items-center justify-content-center" style="min-height:100vh;">
    <div class="login-card">
        <h2 class="text-center"><i class="fa-solid fa-right-to-bracket"></i> Login</h2>
        <% if(request.getAttribute("error") != null) { %>
            <p class="error-message"><%= request.getAttribute("error") %></p>
        <% } %>
        <% if(request.getParameter("registered") != null && request.getParameter("registered").equals("true")) { %>
            <p class="success-message">Registration successful! Please login.</p>
        <% } %>
        <% if(request.getAttribute("success") != null) { %>
            <p class="success-message"><%= request.getAttribute("success") %></p>
        <% } %>
        <form action="login" method="post">
            <div class="mb-3">
                <label for="username" class="form-label"><i class="fa-solid fa-user"></i> Username</label>
                <input type="text" id="username" name="username" class="form-control" required
                       value="<%= request.getParameter("username") != null ? request.getParameter("username") : "" %>">
            </div>
            <div class="mb-3">
                <label for="password" class="form-label"><i class="fa-solid fa-lock"></i> Password</label>
                <input type="password" id="password" name="password" class="form-control" required>
            </div>
            <button type="submit" class="btn btn-primary w-100">Login</button>
        </form>
        <div class="register-link">
            <p>Don't have an account? <a href="register.jsp">Register here</a></p>
        </div>
        <div class="forgot-link">
            <p><a href="forgot_password.jsp">Forgot password?</a></p>
        </div>
    </div>
</div>
</body>
</html>
