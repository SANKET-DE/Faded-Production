
package org.example.fadedproduction.admin;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.List;
import java.util.UUID;

@WebServlet("/admin/add-album")
public class AddAlbumServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null ||
                !Boolean.TRUE.equals(session.getAttribute("adminLoggedIn"))) {
            response.sendRedirect(request.getContextPath() + "/admin/login");
            return;
        }

        request.getRequestDispatcher("/WEB-INF/admin/add-album.jsp")
                .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null ||
                !Boolean.TRUE.equals(session.getAttribute("adminLoggedIn"))) {
            response.sendRedirect(request.getContextPath() + "/admin/login");
            return;
        }
        if (!CsrfProtection.isValid(request)) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }

        request.setCharacterEncoding("UTF-8");

        String projectId = request.getParameter("projectId");
        String title = request.getParameter("title");
        String description = request.getParameter("description");

        if (projectId == null || title == null || description == null
                || projectId.trim().isEmpty()
                || title.trim().isEmpty()
                || description.trim().isEmpty()) {

            response.sendError(HttpServletResponse.SC_BAD_REQUEST);
            return;
        }

        List<Project> projects = ProjectStorage.getAllProjects();

        for (Project project : projects) {

            if (project.getId().equals(projectId)) {

                Album album = new Album(
                        UUID.randomUUID().toString(),
                        title.trim(),
                        description.trim()
                );

                project.getAlbums().add(album);

                ProjectStorage.saveProjects(projects);

                response.sendRedirect(
                        request.getContextPath() + "/admin/projects"
                );

                return;
            }
        }

        response.sendError(HttpServletResponse.SC_NOT_FOUND);
    }
}
