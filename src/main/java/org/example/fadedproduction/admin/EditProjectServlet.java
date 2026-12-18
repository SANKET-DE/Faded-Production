
package org.example.fadedproduction.admin;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.List;

@WebServlet("/admin/edit-project")
public class EditProjectServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || !Boolean.TRUE.equals(session.getAttribute("adminLoggedIn"))) {
            response.sendRedirect(request.getContextPath() + "/admin/login");
            return;
        }

        String id = request.getParameter("id");

        List<Project> projects = ProjectStorage.getAllProjects();

        for (Project project : projects) {

            if (project.getId().equals(id)) {

                request.setAttribute("project", project);

                request.getRequestDispatcher("/WEB-INF/admin/edit-project.jsp")
                        .forward(request, response);

                return;
            }
        }

        response.sendRedirect(request.getContextPath() + "/admin/projects");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || !Boolean.TRUE.equals(session.getAttribute("adminLoggedIn"))) {
            response.sendRedirect(request.getContextPath() + "/admin/login");
            return;
        }
        if (!CsrfProtection.isValid(request)) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }

        request.setCharacterEncoding("UTF-8");

        String id = request.getParameter("id");
        String title = request.getParameter("title");
        String description = request.getParameter("description");
        String category = request.getParameter("category");

        if (id == null || title == null || title.trim().isEmpty()
                || description == null || description.trim().isEmpty()
                || category == null || category.trim().isEmpty()) {

            response.sendRedirect(request.getContextPath() + "/admin/projects");
            return;
        }

        List<Project> projects = ProjectStorage.getAllProjects();

        for (Project project : projects) {

            if (project.getId().equals(id)) {

                project.setTitle(title.trim());
                project.setDescription(description.trim());
                project.setCategory(category.trim());

                ProjectStorage.saveProjects(projects);

                response.sendRedirect(request.getContextPath() + "/admin/projects");
                return;
            }
        }

        response.sendRedirect(request.getContextPath() + "/admin/projects");
    }
}
