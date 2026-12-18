
package org.example.fadedproduction.admin;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;

@WebServlet("/project-image")
public class ImageServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        String projectId = request.getParameter("projectId");
        String fileName = request.getParameter("fileName");

        try {

            Path image = ImageStorage.getImagePath(projectId, fileName);

            if (!Files.exists(image) || !Files.isRegularFile(image)) {
                response.sendError(HttpServletResponse.SC_NOT_FOUND);
                return;
            }

            String contentType = Files.probeContentType(image);

            if (contentType == null ||
                    !(contentType.equals("image/jpeg")
                            || contentType.equals("image/png")
                            || contentType.equals("image/webp"))) {

                response.sendError(HttpServletResponse.SC_UNSUPPORTED_MEDIA_TYPE);
                return;
            }

            response.setContentType(contentType);
            response.setHeader("X-Content-Type-Options", "nosniff");
            response.setContentLengthLong(Files.size(image));

            Files.copy(image, response.getOutputStream());

        } catch (IllegalArgumentException e) {

            response.sendError(HttpServletResponse.SC_BAD_REQUEST);

        }
    }
}
