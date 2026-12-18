
package org.example.fadedproduction.admin;

import jakarta.servlet.http.Part;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.UUID;

public class ImageStorage {

    private static Path getUploadFolder() {

        String folder = System.getenv("FADED_DATA_DIR");

        if (folder == null || folder.trim().isEmpty()) {
            folder = System.getProperty("user.home") + "/FADED-Data";
        }

        return Paths.get(folder)
                .resolve("uploads")
                .resolve("projects");
    }
    private static boolean isValidId(String id) {
        return id != null && id.matches(
                "[a-fA-F0-9]{8}-[a-fA-F0-9]{4}-[a-fA-F0-9]{4}-[a-fA-F0-9]{4}-[a-fA-F0-9]{12}"
        );
    }

    private static byte[] readImage(Part image) throws IOException {

        if (image.getSize() > 5 * 1024 * 1024) {
            throw new IOException("Image must be below 5 MB.");
        }

        try (var input = image.getInputStream()) {

            byte[] data = input.readNBytes(5 * 1024 * 1024 + 1);

            if (data.length > 5 * 1024 * 1024) {
                throw new IOException("Image must be below 5 MB.");
            }

            return data;
        }
    }
    private static String getImageExtension(byte[] data) {

        if (data.length >= 3
                && (data[0] & 255) == 255
                && (data[1] & 255) == 216
                && (data[2] & 255) == 255) {

            return ".jpg";
        }

        if (data.length >= 8
                && (data[0] & 255) == 137
                && data[1] == 80
                && data[2] == 78
                && data[3] == 71
                && data[4] == 13
                && data[5] == 10
                && data[6] == 26
                && data[7] == 10) {

            return ".png";
        }

        if (data.length >= 12
                && data[0] == 'R'
                && data[1] == 'I'
                && data[2] == 'F'
                && data[3] == 'F'
                && data[8] == 'W'
                && data[9] == 'E'
                && data[10] == 'B'
                && data[11] == 'P') {

            return ".webp";
        }

        throw new IllegalArgumentException(
                "Only JPG, PNG and WebP images are allowed."
        );
    }
    public static String saveImage(Part image, String projectId)
            throws IOException {

        if (!isValidId(projectId)) {
            throw new IOException("Invalid project ID.");
        }

        if (image == null || image.getSize() == 0) {
            return "";
        }

        if (image.getSize() > 5 * 1024 * 1024) {
            throw new IOException("Image must be below 5 MB.");
        }

        byte[] data = readImage(image);



        String extension = getImageExtension(data);

        String fileName = UUID.randomUUID() + extension;

        Path folder = getUploadFolder().resolve(projectId).normalize();

        if (!folder.startsWith(getUploadFolder().normalize())) {
            throw new IOException("Invalid project folder.");
        }

        Files.createDirectories(folder);

        Files.write(
                folder.resolve(fileName),
                data,
                java.nio.file.StandardOpenOption.CREATE_NEW
        );

        return fileName;
    }

    public static Path getImagePath(String projectId, String fileName) {
        if (!isValidId(projectId) || fileName == null
                || !fileName.matches("[a-fA-F0-9]{8}-[a-fA-F0-9]{4}-[a-fA-F0-9]{4}-[a-fA-F0-9]{4}-[a-fA-F0-9]{12}\\.(jpg|png|webp)")) {
            throw new IllegalArgumentException("Invalid image path.");
        }

        if (projectId == null || fileName == null
                || !fileName.matches("[a-fA-F0-9-]{36}\\.(jpg|png|webp)")) {
            throw new IllegalArgumentException("Invalid image path.");
        }

        Path folder = getUploadFolder().resolve(projectId).normalize();
        Path image = folder.resolve(fileName).normalize();

        if (!image.startsWith(folder)) {
            throw new IllegalArgumentException("Invalid image path.");
        }

        return image;
    }


    public static String saveAlbumImage(Part image, String projectId, String albumId)
            throws IOException {

        if (!isValidId(projectId) || !isValidId(albumId)) {
            throw new IOException("Invalid project or album ID.");
        }

        if (image == null || image.getSize() == 0) {
            return "";
        }

        if (image.getSize() > 5 * 1024 * 1024) {
            throw new IOException("Image must be below 5 MB.");
        }

        byte[] data = readImage(image);

        String extension;

        if (data.length >= 3
                && (data[0] & 255) == 255
                && (data[1] & 255) == 216
                && (data[2] & 255) == 255) {
            extension = ".jpg";

        } else if (data.length >= 8
                && (data[0] & 255) == 137
                && data[1] == 80
                && data[2] == 78
                && data[3] == 71) {
            extension = ".png";

        } else if (data.length >= 12
                && data[0] == 'R'
                && data[1] == 'I'
                && data[2] == 'F'
                && data[3] == 'F'
                && data[8] == 'W'
                && data[9] == 'E'
                && data[10] == 'B'
                && data[11] == 'P') {
            extension = ".webp";

        } else {
            throw new IOException("Only JPG, PNG and WebP images are allowed.");
        }

        String fileName = UUID.randomUUID() + extension;

        Path baseFolder = getUploadFolder().resolve(projectId).normalize();
        Path folder = baseFolder.resolve(albumId).normalize();

        if (!folder.startsWith(baseFolder)) {
            throw new IOException("Invalid album folder.");
        }

        Files.createDirectories(folder);
        Files.write(folder.resolve(fileName), data);

        return fileName;
    }

    public static void deleteAlbumImage(String projectId, String albumId, String fileName)
            throws IOException {

        if (!isValidId(projectId) || !isValidId(albumId) || fileName == null
                || !fileName.matches("[a-fA-F0-9]{8}-[a-fA-F0-9]{4}-[a-fA-F0-9]{4}-[a-fA-F0-9]{4}-[a-fA-F0-9]{12}\\.(jpg|png|webp)")) {
            throw new IllegalArgumentException("Invalid image path.");
        }

        if (projectId == null || albumId == null || fileName == null
                || !fileName.matches("[a-fA-F0-9-]{36}\\.(jpg|png|webp)")) {
            throw new IllegalArgumentException("Invalid image path.");
        }

        Path baseFolder = getUploadFolder().resolve(projectId).normalize();
        Path albumFolder = baseFolder.resolve(albumId).normalize();
        Path image = albumFolder.resolve(fileName).normalize();

        if (!albumFolder.startsWith(baseFolder)
                || !image.startsWith(albumFolder)) {
            throw new IllegalArgumentException("Invalid image path.");
        }

        Files.deleteIfExists(image);
    }

}
