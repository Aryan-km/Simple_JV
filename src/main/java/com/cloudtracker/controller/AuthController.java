package com.cloudtracker.controller;

import com.cloudtracker.model.User;
import com.cloudtracker.service.AuthService;

import javax.servlet.http.*;
import java.io.IOException;

public class AuthController extends HttpServlet {

    private final AuthService service = new AuthService();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {

        String action = req.getPathInfo();

        if ("/login".equals(action)) {

            User user = service.login(
                    req.getParameter("username"),
                    req.getParameter("password")
            );

            if (user != null) {
                req.getSession().setAttribute("user", user);
                resp.sendRedirect(req.getContextPath() + "/dashboard");
            } else {
                resp.sendRedirect(req.getContextPath() + "/login.jsp");
            }

        } else if ("/register".equals(action)) {

            service.register(
                    req.getParameter("username"),
                    req.getParameter("password")
            );

            resp.sendRedirect(req.getContextPath() + "/login.jsp");
        }
    }
}
