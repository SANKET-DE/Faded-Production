
package org.example.fadedproduction.admin;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import org.mindrot.jbcrypt.BCrypt;

import java.io.IOException;

@WebServlet("/admin/login")
public class AdminLoginServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.getRequestDispatcher("/WEB-INF/admin/login.jsp")
                .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        String adminUsername = System.getenv("FADED_ADMIN_USERNAME");
        String passwordHash = System.getenv("FADED_ADMIN_PASSWORD_HASH");

        boolean validLogin = false;

        if (username != null && password != null
                && adminUsername != null && passwordHash != null) {

            try {
                validLogin = adminUsername.equals(username)
                        && BCrypt.checkpw(password, passwordHash);
            } catch (IllegalArgumentException e) {
                validLogin = false;
            }
        }

        if (validLogin) {

            HttpSession session = request.getSession(true);

            request.changeSessionId();

            session.setAttribute("adminLoggedIn", true);
            session.setMaxInactiveInterval(15 * 60);

            response.sendRedirect(request.getContextPath() + "/admin/dashboard");

        } else {

            response.sendRedirect(request.getContextPath() + "/admin/login?error=1");

        }
    }
}
