package org.example.fadedproduction.controller.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet(urlPatterns = {"/home", "/about", "/services", "/contact"})
public class PageController extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String path = request.getServletPath();
        String page = "home";

        if (path.equals("/about")) {
            page = "about";
        }

        else if (path.equals("/services")) {
            page = "services";
        }
        else if (path.equals("/contact")) {
            page = "contact";
        }

        request.getRequestDispatcher("/WEB-INF/views/" + page + ".jsp")
                .forward(request, response);
    }
}
