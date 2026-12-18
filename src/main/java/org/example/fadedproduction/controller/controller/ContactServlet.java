
package org.example.fadedproduction.controller.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import jakarta.mail.*;
import jakarta.mail.internet.*;

import java.io.IOException;
import java.util.Properties;

@WebServlet("/send-message")
public class ContactServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String service = request.getParameter("service");
        String message = request.getParameter("message");

        if (name == null || name.trim().isEmpty()
                || email == null || email.trim().isEmpty()
                || service == null || service.trim().isEmpty()
                || message == null || message.trim().isEmpty()) {

            response.sendRedirect(request.getContextPath() + "/contact?status=error");
            return;
        }

        String senderEmail = System.getenv("FADED_SMTP_EMAIL");
        String appPassword = System.getenv("FADED_SMTP_PASSWORD");

        if (senderEmail == null || appPassword == null) {
            response.sendError(500, "Email configuration missing.");
            return;
        }

        Properties properties = new Properties();
        properties.put("mail.smtp.host", "smtp.gmail.com");
        properties.put("mail.smtp.port", "587");
        properties.put("mail.smtp.auth", "true");
        properties.put("mail.smtp.starttls.enable", "true");

        Session session = Session.getInstance(properties, new Authenticator() {
            @Override
            protected PasswordAuthentication getPasswordAuthentication() {
                return new PasswordAuthentication(senderEmail, appPassword);
            }
        });

        try {
            Message mail = new MimeMessage(session);

            mail.setFrom(new InternetAddress(senderEmail));
            mail.setRecipients(Message.RecipientType.TO,
                    InternetAddress.parse(senderEmail));

            mail.setReplyTo(new Address[]{
                    new InternetAddress(email, true)
            });

            mail.setSubject("New Contact Message - FADED Production");

            String mailContent =
                    "New message from FADED Production website\n\n" +
                            "Name: " + name + "\n" +
                            "Email: " + email + "\n" +
                            "Service: " + service + "\n\n" +
                            "Message:\n" + message;

            mail.setText(mailContent);

            Transport.send(mail);

            response.sendRedirect(request.getContextPath() + "/contact?status=success");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/contact?status=error");
        }
    }
}
