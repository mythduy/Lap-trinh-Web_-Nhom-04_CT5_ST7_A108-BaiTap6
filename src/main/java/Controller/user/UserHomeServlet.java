package Controller.user;

import Repository.CategoryRepository;
import Model.Category;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/user/home")
public class UserHomeServlet extends HttpServlet {
    private CategoryRepository repo = new CategoryRepository();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        List<Category> categories = repo.findAll();
        req.setAttribute("categories", categories);
        req.getRequestDispatcher("/WEB-INF/user/home.jsp").forward(req, resp);
    }
}
