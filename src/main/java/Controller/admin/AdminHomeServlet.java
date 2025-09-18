package Controller.admin;

import Repository.CategoryRepository;
import Model.Category;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/admin/home")
public class AdminHomeServlet extends HttpServlet {
    private CategoryRepository repo = new CategoryRepository();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            List<Category> categories = repo.findAll();
            req.setAttribute("categories", categories);
            req.getRequestDispatcher("/WEB-INF/admin/home.jsp").forward(req, resp);
        } catch (Exception e) {
            req.setAttribute("error", "Cannot load categories: " + e.getMessage());
            req.getRequestDispatcher("/WEB-INF/admin/home.jsp").forward(req, resp);
        }
    }
}
