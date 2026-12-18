
package org.example.fadedproduction.admin;

import com.google.gson.Gson;
import com.google.gson.GsonBuilder;
import com.google.gson.reflect.TypeToken;

import java.io.IOException;
import java.lang.reflect.Type;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.StandardCopyOption;
import java.nio.file.AtomicMoveNotSupportedException;
import java.util.ArrayList;
import java.util.List;

public class ProjectStorage {

    private static final Gson gson = new GsonBuilder()
            .setPrettyPrinting()
            .create();

    private static Path getDataFolder() {

        String folder = System.getenv("FADED_DATA_DIR");

        if (folder == null || folder.trim().isEmpty()) {
            folder = System.getProperty("user.home") + "/FADED-Data";
        }

        return Paths.get(folder);
    }

    private static Path getFilePath() {
        return getDataFolder().resolve("projects.json");
    }

    public static synchronized List<Project> getAllProjects() throws IOException {

        Path file = getFilePath();

        if (!Files.exists(file)) {
            Files.createDirectories(file.getParent());
            Files.writeString(file, "[]");
            return new ArrayList<>();
        }

        String json = Files.readString(file);

        Type type = new TypeToken<ArrayList<Project>>() {}.getType();

        List<Project> projects = gson.fromJson(json, type);

        if (projects == null) {
            return new ArrayList<>();
        }

        return projects;
    }

    public static synchronized void saveProjects(List<Project> projects)
            throws IOException {

        Path file = getFilePath();

        Files.createDirectories(file.getParent());

        Path tempFile = file.resolveSibling("projects.tmp");

        String json = gson.toJson(projects);

        Files.writeString(tempFile, json);

        try {
            Files.move(tempFile, file,
                    StandardCopyOption.REPLACE_EXISTING,
                    StandardCopyOption.ATOMIC_MOVE);
        } catch (AtomicMoveNotSupportedException e) {
            Files.move(tempFile, file,
                    StandardCopyOption.REPLACE_EXISTING);
        }
    }
}
