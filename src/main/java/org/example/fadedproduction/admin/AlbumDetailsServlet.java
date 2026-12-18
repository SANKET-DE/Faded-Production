
package org.example.fadedproduction.admin;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet("/album-details")
public class AlbumDetailsServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        String projectId = request.getParameter("projectId");
        String albumId = request.getParameter("albumId");

        if (projectId == null || albumId == null) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST);
            return;
        }

        List<Project> projects = ProjectStorage.getAllProjects();

        for (Project project : projects) {

            if (project.getId().equals(projectId)) {

                for (Album album : project.getAlbums()) {

                    if (album.getId().equals(albumId)) {

                        request.setAttribute("project", project);
                        request.setAttribute("album", album);

                        request.getRequestDispatcher(
                                        "/WEB-INF/views/album-details.jsp")
                                .forward(request, response);

                        return;
                    }
                }
            }
        }

        response.sendError(HttpServletResponse.SC_NOT_FOUND);
    }
}
