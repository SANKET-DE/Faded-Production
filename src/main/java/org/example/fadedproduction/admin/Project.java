
package org.example.fadedproduction.admin;

import java.util.ArrayList;
import java.util.List;

public class Project {

    private String id;
    private String title;
    private String description;
    private String category;
    private String coverImage;
    private String date;
    private List<Album> albums;

    public Project() {
        this.albums = new ArrayList<>();
    }

    public Project(String id, String title, String description,
                   String category, String coverImage, String date) {

        this.id = id;
        this.title = title;
        this.description = description;
        this.category = category;
        this.coverImage = coverImage;
        this.date = date;
        this.albums = new ArrayList<>();
    }

    public String getId() {
        return id;
    }

    public void setId(String id) {
        this.id = id;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public String getCategory() {
        return category;
    }

    public void setCategory(String category) {
        this.category = category;
    }

    public String getCoverImage() {
        return coverImage;
    }

    public void setCoverImage(String coverImage) {
        this.coverImage = coverImage;
    }

    public String getDate() {
        return date;
    }

    public void setDate(String date) {
        this.date = date;
    }

    public List<Album> getAlbums() {
        if (albums == null) {
            albums = new ArrayList<>();
        }
        return albums;
    }

    public void setAlbums(List<Album> albums) {
        this.albums = albums;
    }
}
