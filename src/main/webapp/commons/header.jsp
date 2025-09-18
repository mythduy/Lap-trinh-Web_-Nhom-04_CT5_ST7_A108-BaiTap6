<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="Model.User" %>
<%
    User user = (User) session.getAttribute("user");
    String homeUrl = request.getContextPath() + "/index.jsp";
    if (user != null) {
        if (user.getRoleid() == 1) homeUrl = request.getContextPath() + "/user/home";
        else if (user.getRoleid() == 2) homeUrl = request.getContextPath() + "/manager/home";
        else if (user.getRoleid() == 3) homeUrl = request.getContextPath() + "/admin/home";
    }
%>
<nav class="navbar navbar-expand-lg navbar-light bg-light mb-3">
    <div class="container-fluid">
        <a class="navbar-brand" href="<%= homeUrl %>"><i class="fa-solid fa-store"></i> Web Bán Hàng</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav"
            aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse justify-content-end" id="navbarNav">
            <ul class="navbar-nav">
                <% if (user != null) { %>
                    <li class="nav-item">
                        <span class="navbar-text me-3">
                            <i class="fa-solid fa-user"></i> <%= user.getUsername() %>
                        </span>
                    </li>
                    <li class="nav-item">
                        <a href="<%= request.getContextPath() %>/profile" class="btn btn-outline-primary btn-sm me-2">Profile</a>
                    </li>
                    <li class="nav-item">
                        <a href="<%= request.getContextPath() %>/logout" class="btn btn-outline-danger btn-sm">Logout</a>
                    </li>
                <% } else { %>
                    <li class="nav-item">
                        <a href="<%= request.getContextPath() %>/login.jsp" class="btn btn-outline-primary btn-sm">Login</a>
                    </li>
                <% } %>
            </ul>
        </div>
    </div>
</nav>