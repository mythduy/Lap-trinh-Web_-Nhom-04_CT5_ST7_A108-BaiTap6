package Filter;

import Model.User;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebFilter("/*")
public class RoleFilter implements Filter {
    public void doFilter(ServletRequest req, ServletResponse res, FilterChain chain)
            throws IOException, ServletException {
        HttpServletRequest request = (HttpServletRequest) req;
        HttpServletResponse response = (HttpServletResponse) res;
        HttpSession session = request.getSession(false);
        String uri = request.getRequestURI();

        // Bỏ qua các trang public và các chức năng cần cho phép
        if (uri.endsWith("login.jsp") || uri.endsWith("login") ||
            uri.endsWith("register.jsp") || uri.endsWith("register") ||
            uri.endsWith("forgot_password.jsp") || uri.endsWith("forgot-password") ||
            uri.endsWith("reset_password.jsp") || uri.endsWith("reset-password") ||
            uri.endsWith("profile") || uri.endsWith("logout") ||
            uri.endsWith("admin/category") || uri.endsWith("user/category") ||
            uri.contains("/css") || uri.contains("/js") || uri.contains("/images") ||
            uri.contains("/uploads")) {
            chain.doFilter(req, res);
            return;
        }

        User user = (session != null) ? (User) session.getAttribute("user") : null;
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        int roleid = user.getRoleid();
        if (uri.startsWith(request.getContextPath() + "/admin/")) {
            if (roleid != 3) {
                response.sendRedirect(request.getContextPath() + "/login.jsp");
                return;
            }
        } else if (uri.startsWith(request.getContextPath() + "/manager/")) {
            if (roleid != 2) {
                response.sendRedirect(request.getContextPath() + "/login.jsp");
                return;
            }
        } else if (uri.startsWith(request.getContextPath() + "/user/")) {
            if (roleid != 1) {
                response.sendRedirect(request.getContextPath() + "/login.jsp");
                return;
            }
        }
        chain.doFilter(req, res);
    }
}
