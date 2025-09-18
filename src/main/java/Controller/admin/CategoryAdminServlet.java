package Controller.admin;

import Repository.CategoryRepository;
import Model.Category;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/admin/category")
public class CategoryAdminServlet extends HttpServlet {
    private CategoryRepository repo = new CategoryRepository();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        if ("edit".equals(action)) {
            try {
                int id = Integer.parseInt(req.getParameter("id"));
                Category c = repo.find(id);
                if (c != null) req.setAttribute("category", c);
            } catch (Exception ignored) {}
        }
        String search = req.getParameter("search");
        List<Category> list = (search != null && !search.isEmpty())
            ? repo.searchByName(search)
            : repo.findAll();
        req.setAttribute("categories", list);
        req.getRequestDispatcher("/WEB-INF/admin/category.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        if ("create".equals(action)) {
            String name = req.getParameter("name");
            if (name != null && !name.trim().isEmpty()) {
                Category c = new Category();
                c.setName(name.trim());
                repo.create(c);
            }
        } else if ("update".equals(action)) {
            try {
                int id = Integer.parseInt(req.getParameter("id"));
                String name = req.getParameter("name");
                Category c = repo.find(id);
                if (c != null && name != null && !name.trim().isEmpty()) {
                    c.setName(name.trim());
                    repo.update(c);
                }
            } catch (Exception ignored) {}
        } else if ("delete".equals(action)) {
            try {
                int id = Integer.parseInt(req.getParameter("id"));
                repo.delete(id);
            } catch (Exception ignored) {}
        }
        resp.sendRedirect(req.getContextPath() + "/admin/category");
    }
}
