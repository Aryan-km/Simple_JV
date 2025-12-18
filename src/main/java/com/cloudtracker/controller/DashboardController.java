package com.cloudtracker.controller;

import com.cloudtracker.model.User;
import com.cloudtracker.service.DashboardService;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

public class DashboardController extends HttpServlet {

    private final DashboardService service = new DashboardService();

    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        User user = (User) req.getSession().getAttribute("user");
        req.setAttribute("usageList", service.getUsageSummary(user.getUserId()));
        req.getRequestDispatcher("dashboard.jsp").forward(req, resp);
    }
}
