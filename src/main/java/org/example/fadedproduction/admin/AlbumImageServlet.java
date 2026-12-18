
package org.example.fadedproduction.admin;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;

@WebServlet("/album-image")
public class AlbumImageServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        String projectId = request.getParameter("projectId");
        String albumId = request.getParameter("albumId");
        String fileName = request.getParameter("file");

        if (projectId == null || albumId == null
                || !projectId.matches("[a-fA-F0-9]{8}-[a-fA-F0-9]{4}-[a-fA-F0-9]{4}-[a-fA-F0-9]{4}-[a-fA-F0-9]{12}")
                || !albumId.matches("[a-fA-F0-9]{8}-[a-fA-F0-9]{4}-[a-fA-F0-9]{4}-[a-fA-F0-9]{4}-[a-fA-F0-9]{12}")) {

            response.sendError(HttpServletResponse.SC_BAD_REQUEST);
            return;
        }

        if (!projectId.matches("[a-fA-F0-9-]{36}")
                || !albumId.matches("[a-fA-F0-9-]{36}")
                || !fileName.matches("[a-fA-F0-9-]{36}\\.(jpg|png|webp)")) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST);
            return;
        }

        String folder = System.getenv("FADED_DATA_DIR");

        if (folder == null || folder.trim().isEmpty()) {
            folder = System.getProperty("user.home") + "/FADED-Data";
        }

        Path base = Paths.get(folder)
                .resolve("uploads")
                .resolve("projects")
                .resolve(projectId)
                .normalize();

        Path image = base.resolve(albumId)
                .resolve(fileName)
                .normalize();

        if (!image.startsWith(base)) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST);
            return;
        }

        if (!Files.exists(image) || !Files.isRegularFile(image)) {
            response.sendError(HttpServletResponse.SC_NOT_FOUND);
            return;
        }

        String type = Files.probeContentType(image);

        if (type == null || !type.startsWith("image/")) {
            response.sendError(HttpServletResponse.SC_UNSUPPORTED_MEDIA_TYPE);
            return;
        }

        response.setContentType(type);
        response.setContentLengthLong(Files.size(image));

        Files.copy(image, response.getOutputStream());
    }
}
