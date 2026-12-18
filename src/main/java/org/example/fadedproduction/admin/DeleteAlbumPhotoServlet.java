
package org.example.fadedproduction.admin;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet("/admin/delete-album-photo")
public class DeleteAlbumPhotoServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        if (request.getSession(false) == null
                || !Boolean.TRUE.equals(
                request.getSession(false).getAttribute("adminLoggedIn"))) {

            response.sendRedirect(request.getContextPath() + "/admin/login");
            return;
        }

        if (!CsrfProtection.isValid(request)) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }

        String projectId = request.getParameter("projectId");
        String albumId = request.getParameter("albumId");
        String photoId = request.getParameter("photoId");

        if (projectId == null || albumId == null || photoId == null) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST);
            return;
        }

        List<Project> projects = ProjectStorage.getAllProjects();

        for (Project project : projects) {

            if (project.getId().equals(projectId)) {

                for (Album album : project.getAlbums()) {

                    if (album.getId().equals(albumId)) {

                        Photo selectedPhoto = null;

                        for (Photo photo : album.getPhotos()) {
                            if (photo.getId().equals(photoId)) {
                                selectedPhoto = photo;
                                break;
                            }
                        }

                        if (selectedPhoto == null) {
                            response.sendError(HttpServletResponse.SC_NOT_FOUND);
                            return;
                        }

                        String fileName = selectedPhoto.getFileName();

                        album.getPhotos().remove(selectedPhoto);

                        ProjectStorage.saveProjects(projects);

                        ImageStorage.deleteAlbumImage(
                                projectId, albumId, fileName
                        );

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
