<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>Admin - Category</title>
</head>
<body>
    <h2>Category Management</h2>
    <form method="get">
        <input type="text" name="search" placeholder="Search..." value="${param.search}">
        <button type="submit">Search</button>
    </form>
    <form method="post">
        <input type="hidden" name="action" value="${category != null ? 'update' : 'create'}">
        <input type="hidden" name="id" value="${category != null ? category.id : ''}">
        <input type="text" name="name" placeholder="Category name" value="${category != null ? category.name : ''}" required>
        <button type="submit">${category != null ? 'Update' : 'Add'}</button>
    </form>
    <table border="1">
        <tr><th>ID</th><th>Name</th><th>Action</th></tr>
        <c:forEach var="c" items="${categories}">
            <tr>
                <td>${c.id}</td>
                <td>${c.name}</td>
                <td>
                    <a href="?action=edit&id=${c.id}">Edit</a>
                    <form method="post" style="display:inline">
                        <input type="hidden" name="action" value="delete">
                        <input type="hidden" name="id" value="${c.id}">
                        <button type="submit" onclick="return confirm('Delete?')">Delete</button>
                    </form>
                </td>
            </tr>
        </c:forEach>
    </table>
</body>
</html>
