
package org.example.fadedproduction.admin;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet("/project-details")
public class ProjectDetailsServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        String projectId = request.getParameter("id");

        if (projectId == null || projectId.trim().isEmpty()) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST);
            return;
        }

        List<Project> projects = ProjectStorage.getAllProjects();

        for (Project project : projects) {

            if (project.getId().equals(projectId)) {

                request.setAttribute("project", project);

                request.getRequestDispatcher("/WEB-INF/views/project-details.jsp")
                        .forward(request, response);

                return;
            }
        }

        response.sendError(HttpServletResponse.SC_NOT_FOUND);
    }
}
