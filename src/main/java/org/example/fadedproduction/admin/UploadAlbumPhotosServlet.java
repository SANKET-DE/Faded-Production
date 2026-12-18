
package org.example.fadedproduction.admin;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.http.Part;

import java.io.IOException;
import java.util.List;
import java.util.UUID;

@WebServlet("/admin/upload-album-photos")
@MultipartConfig(
        fileSizeThreshold = 1024 * 1024,
        maxFileSize = 5 * 1024 * 1024,
        maxRequestSize = 50 * 1024 * 1024
)
public class UploadAlbumPhotosServlet extends HttpServlet {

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
        String albumId = request.getParameter("albumId");

        if (projectId == null || albumId == null ||
                projectId.trim().isEmpty() || albumId.trim().isEmpty()) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST);
            return;
        }

        List<Project> projects = ProjectStorage.getAllProjects();

        for (Project project : projects) {

            if (project.getId().equals(projectId)) {

                for (Album album : project.getAlbums()) {

                    if (album.getId().equals(albumId)) {

                        for (Part part : request.getParts()) {

                            if ("photos".equals(part.getName())
                                    && part.getSize() > 0) {

                                String fileName = ImageStorage.saveAlbumImage(
                                        part, projectId, albumId
                                );

                                Photo photo = new Photo(
                                        UUID.randomUUID().toString(),
                                        fileName,
                                        fileName,
                                        ""
                                );

                                album.getPhotos().add(photo);
                            }
                        }

                        ProjectStorage.saveProjects(projects);

                        response.sendRedirect(
                                request.getContextPath()
                                        + "/admin/albums?projectId=" + projectId
                        );

                        return;
                    }
                }
            }
        }

        response.sendError(HttpServletResponse.SC_NOT_FOUND);
    }
}
