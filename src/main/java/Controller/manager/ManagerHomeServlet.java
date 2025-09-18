package Controller.manager;

import Repository.CategoryRepository;
import Model.Category;
import Model.User;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/manager/home")
public class ManagerHomeServlet extends HttpServlet {
    private CategoryRepository repo = new CategoryRepository();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        User user = (User) session.getAttribute("user");
        List<Category> categories = repo.findByUserId(user.getId());
        req.setAttribute("categories", categories);
        req.getRequestDispatcher("/WEB-INF/manager/home.jsp").forward(req, resp);
    }
}
