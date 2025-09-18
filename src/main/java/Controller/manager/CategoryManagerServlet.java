package Controller.manager;

import Repository.CategoryRepository;
import Model.Category;
import Model.User;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/manager/category")
public class CategoryManagerServlet extends HttpServlet {
    private CategoryRepository repo = new CategoryRepository();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        User user = (User) session.getAttribute("user");
        String action = req.getParameter("action");
        if ("edit".equals(action)) {
            try {
                int id = Integer.parseInt(req.getParameter("id"));
                Category c = repo.find(id);
                if (c != null && c.getUserid() == user.getId()) {
                    req.setAttribute("category", c);
                }
            } catch (Exception ignored) {}
        }
        List<Category> list = repo.findByUserId(user.getId());
        req.setAttribute("categories", list);
        req.getRequestDispatcher("/WEB-INF/manager/category.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        User user = (User) session.getAttribute("user");
        String action = req.getParameter("action");
        if ("create".equals(action)) {
            String name = req.getParameter("name");
            if (name != null && !name.trim().isEmpty()) {
                Category c = new Category();
                c.setName(name.trim());
                c.setUserid(user.getId());
                repo.create(c);
            }
        } else if ("update".equals(action)) {
            try {
                int id = Integer.parseInt(req.getParameter("id"));
                String name = req.getParameter("name");
                Category c = repo.find(id);
                if (c != null && c.getUserid() == user.getId() && name != null && !name.trim().isEmpty()) {
                    c.setName(name.trim());
                    repo.update(c);
                }
            } catch (Exception ignored) {}
        } else if ("delete".equals(action)) {
            try {
                int id = Integer.parseInt(req.getParameter("id"));
                Category c = repo.find(id);
                if (c != null && c.getUserid() == user.getId()) {
                    repo.delete(id);
                }
            } catch (Exception ignored) {}
        }
        resp.sendRedirect(req.getContextPath() + "/manager/category");
    }
}
