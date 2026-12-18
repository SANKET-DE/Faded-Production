<%@ page import="org.example.fadedproduction.admin.CsrfProtection" %>
<%@ page import="org.example.fadedproduction.admin.Photo" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="org.example.fadedproduction.admin.Project" %>
<%@ page import="org.example.fadedproduction.admin.Album" %>
<%@ page import="java.util.List" %>
<%@ page import="org.example.fadedproduction.admin.HtmlUtils" %>

<%
    Project project = (Project) request.getAttribute("project");
    List<Album> albums = project.getAlbums();
%>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Manage Albums | FADED Production</title>

    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>

<body class="admin-dashboard-page">

<div class="admin-main">

    <div class="admin-topbar">
        <h2>Manage Albums</h2>
        <a href="${pageContext.request.contextPath}/admin/projects">Back to Projects</a>
    </div>

    <div class="admin-welcome">
        <h1><%= HtmlUtils.escape(project.getTitle()) %></h1>
        <p>Manage albums for this project.</p>
    </div>

    <div class="admin-stat-card">

        <a href="${pageContext.request.contextPath}/admin/add-album?projectId=<%= java.net.URLEncoder.encode(project.getId(), "UTF-8") %>">
            + Add New Album
        </a>

        <br><br>

        <% if (albums.isEmpty()) { %>

        <p>No albums created yet.</p>

        <% } else { %>

        <% for (Album album : albums) { %>

        <div class="admin-stat-card">

            <h3><%= HtmlUtils.escape(album.getTitle()) %></h3>

            <p><%= HtmlUtils.escape(album.getDescription()) %></p>

            <p>Photos: <%= album.getPhotos().size() %></p>


            <div class="admin-photo-grid">

                <% for (Photo photo : album.getPhotos()) { %>

                <div class="admin-photo-item">

                    <img src="${pageContext.request.contextPath}/album-image?projectId=<%= java.net.URLEncoder.encode(project.getId(), "UTF-8") %>&albumId=<%= java.net.URLEncoder.encode(album.getId(), "UTF-8") %>&file=<%= java.net.URLEncoder.encode(photo.getFileName(), "UTF-8") %>"
                         alt="<%= HtmlUtils.escape(photo.getCaption()) %>"
                         style="width:180px;height:130px;object-fit:cover;">

                    <p><%= HtmlUtils.escape(photo.getCaption()) %></p>

                    <form action="${pageContext.request.contextPath}/admin/delete-album-photo"
                          method="post"
                          onsubmit="return confirm('Are you sure you want to delete this photo?');">

                        <input type="hidden" name="projectId"
                               value="<%= HtmlUtils.escape(project.getId()) %>">

                        <input type="hidden" name="albumId"
                               value="<%= HtmlUtils.escape(album.getId()) %>">

                        <input type="hidden" name="photoId"
                               value="<%= HtmlUtils.escape(photo.getId()) %>">

                        <button type="submit">Delete Photo</button>
                        <input type="hidden" name="csrfToken"
                               value="<%= CsrfProtection.getToken(request) %>">

                    </form>

                </div>

                <% } %>

            </div>


            <form action="${pageContext.request.contextPath}/admin/upload-album-photos"
                  method="post"
                  enctype="multipart/form-data">

                <input type="hidden" name="projectId"
                       value="<%= HtmlUtils.escape(project.getId()) %>">

                <input type="hidden" name="albumId"
                       value="<%= HtmlUtils.escape(album.getId()) %>">

                <label>Select Photos</label>

                <input type="file"
                       name="photos"
                       accept="image/jpeg,image/png,image/webp"
                       multiple
                       required>

                <br><br>

                <button type="submit">Upload Photos</button>
                <input type="hidden" name="csrfToken"
                       value="<%= CsrfProtection.getToken(request) %>">

            </form>


        </div>

        <% } %>

        <% } %>

    </div>

</div>

</body>
</html>
