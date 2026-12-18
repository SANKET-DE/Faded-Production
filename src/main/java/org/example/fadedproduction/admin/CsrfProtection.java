
package org.example.fadedproduction.admin;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;

import java.security.MessageDigest;
import java.security.SecureRandom;
import java.util.Base64;

public class CsrfProtection {

    public static String getToken(HttpServletRequest request) {

        HttpSession session = request.getSession(true);

        String token = (String) session.getAttribute("csrfToken");

        if (token == null) {

            byte[] bytes = new byte[32];

            new SecureRandom().nextBytes(bytes);

            token = Base64.getUrlEncoder().withoutPadding()
                    .encodeToString(bytes);

            session.setAttribute("csrfToken", token);
        }

        return token;
    }

    public static boolean isValid(HttpServletRequest request) {

        HttpSession session = request.getSession(false);

        if (session == null) {
            return false;
        }

        String sessionToken = (String) session.getAttribute("csrfToken");
        String requestToken = request.getParameter("csrfToken");

        if (sessionToken == null || requestToken == null) {
            return false;
        }

        return MessageDigest.isEqual(
                sessionToken.getBytes(),
                requestToken.getBytes()
        );
    }
}
