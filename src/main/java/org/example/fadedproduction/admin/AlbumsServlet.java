
package org.example.fadedproduction.admin;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.List;

@WebServlet("/admin/albums")
public class AlbumsServlet extends HttpServlet {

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

        String projectId = request.getParameter("projectId");

        List<Project> projects = ProjectStorage.getAllProjects();

        for (Project project : projects) {

            if (project.getId().equals(projectId)) {

                request.setAttribute("project", project);

                request.getRequestDispatcher("/WEB-INF/admin/albums.jsp")
                        .forward(request, response);

                return;
            }
        }

        response.sendError(HttpServletResponse.SC_NOT_FOUND);
    }
}
