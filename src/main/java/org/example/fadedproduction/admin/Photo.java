
package org.example.fadedproduction.admin;

public class Photo {

    private String id;
    private String fileName;
    private String caption;
    private String description;

    public Photo() {
    }

    public Photo(String id, String fileName, String caption, String description) {
        this.id = id;
        this.fileName = fileName;
        this.caption = caption;
        this.description = description;
    }

    public String getId() {
        return id;
    }

    public void setId(String id) {
        this.id = id;
    }

    public String getFileName() {
        return fileName;
    }

    public void setFileName(String fileName) {
        this.fileName = fileName;
    }

    public String getCaption() {
        return caption;
    }

    public void setCaption(String caption) {
        this.caption = caption;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }
}
