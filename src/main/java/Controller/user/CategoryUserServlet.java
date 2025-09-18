package Controller.user;

import Repository.CategoryRepository;
import Model.Category;
import Model.User;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/user/category")
public class CategoryUserServlet extends HttpServlet {
    private CategoryRepository categoryRepository;

    @Override
    public void init() {
        categoryRepository = new CategoryRepository();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("user") : null;
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }
        List<Category> categories = categoryRepository.findByUserId(user.getId());
        request.setAttribute("categories", categories);

        // Nếu có tham số editId thì lấy category để hiển thị lên form sửa
        String editId = request.getParameter("editId");
        if (editId != null) {
            try {
                int id = Integer.parseInt(editId);
                Category editCategory = categoryRepository.find(id);
                if (editCategory != null && editCategory.getUserid() == user.getId()) {
                    request.setAttribute("editCategory", editCategory);
                }
            } catch (Exception ignored) {}
        }

        request.getRequestDispatcher("/user/category.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("user") : null;
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }
        String action = request.getParameter("action");
        if ("add".equals(action)) {
            addCategory(request, response, user);
        } else if ("edit".equals(action)) {
            updateCategory(request, response, user);
        } else if ("delete".equals(action)) {
            deleteCategory(request, response, user);
        }
    }

    private void addCategory(HttpServletRequest request, HttpServletResponse response, User user) throws ServletException, IOException {
        String name = request.getParameter("name");
        String description = request.getParameter("description");
        if (name == null || name.trim().isEmpty()) {
            request.setAttribute("error", "Category name is required");
            doGet(request, response);
            return;
        }
        Category category = new Category();
        category.setName(name.trim());
        category.setDescription(description != null ? description.trim() : "");
        category.setUserid(user.getId());
        boolean success = categoryRepository.addCategory(category);
        if (success) {
            response.sendRedirect(request.getContextPath() + "/user/category?success=Category added successfully");
        } else {
            request.setAttribute("error", "Failed to add category");
            doGet(request, response);
        }
    }

    private void updateCategory(HttpServletRequest request, HttpServletResponse response, User user) throws ServletException, IOException {
        String idStr = request.getParameter("id");
        String name = request.getParameter("name");
        String description = request.getParameter("description");
        int id;
        try {
            id = Integer.parseInt(idStr);
        } catch (Exception e) {
            request.setAttribute("error", "Invalid category ID");
            doGet(request, response);
            return;
        }
        Category category = categoryRepository.find(id);
        if (category == null || category.getUserid() != user.getId()) {
            request.setAttribute("error", "You do not have permission to edit this category");
            doGet(request, response);
            return;
        }
        category.setName(name != null ? name.trim() : "");
        category.setDescription(description != null ? description.trim() : "");
        boolean success = categoryRepository.updateCategory(category);
        if (success) {
            response.sendRedirect(request.getContextPath() + "/user/category?success=Category updated successfully");
        } else {
            request.setAttribute("error", "Failed to update category");
            doGet(request, response);
        }
    }

    private void deleteCategory(HttpServletRequest request, HttpServletResponse response, User user) throws ServletException, IOException {
        String idStr = request.getParameter("id");
        int id;
        try {
            id = Integer.parseInt(idStr);
        } catch (Exception e) {
            request.setAttribute("error", "Invalid category ID");
            doGet(request, response);
            return;
        }
        Category category = categoryRepository.find(id);
        if (category == null || category.getUserid() != user.getId()) {
            request.setAttribute("error", "You do not have permission to delete this category");
            doGet(request, response);
            return;
        }
        boolean success = categoryRepository.deleteCategory(id);
        if (success) {
            response.sendRedirect(request.getContextPath() + "/user/category?success=Category deleted successfully");
        } else {
            request.setAttribute("error", "Failed to delete category");
            doGet(request, response);
        }
    }
}