package org.example.fadedproduction.admin;

import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.time.LocalDate;
import java.util.List;
import java.util.UUID;

@WebServlet("/admin/add-project")
@MultipartConfig(
        fileSizeThreshold = 1024 * 1024,
        maxFileSize = 5 * 1024 * 1024,
        maxRequestSize = 10 * 1024 * 1024
)
public class AddProjectServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || !Boolean.TRUE.equals(session.getAttribute("adminLoggedIn"))) {
            response.sendRedirect(request.getContextPath() + "/admin/login");
            return;
        }

        request.getRequestDispatcher("/WEB-INF/admin/add-project.jsp")
                .forward(request, response);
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

        String title = request.getParameter("title");
        String description = request.getParameter("description");
        String category = request.getParameter("category");

        if (title == null || title.trim().isEmpty()
                || description == null || description.trim().isEmpty()
                || category == null || category.trim().isEmpty()) {

            response.sendRedirect(request.getContextPath() + "/admin/add-project?error=1");
            return;
        }

        String projectId = UUID.randomUUID().toString();

        String imageFileName = ImageStorage.saveImage(
                request.getPart("coverImage"),
                projectId
        );

        Project project = new Project(
                projectId,
                title.trim(),
                description.trim(),
                category.trim(),
                imageFileName,
                LocalDate.now().toString()
        );

        List<Project> projects = ProjectStorage.getAllProjects();
        projects.add(project);

        ProjectStorage.saveProjects(projects);

        response.sendRedirect(request.getContextPath() + "/admin/add-project?success=1");
    }
}
