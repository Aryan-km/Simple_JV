package com.cloudtracker.controller;

import com.cloudtracker.model.UsageRecord;
import com.cloudtracker.model.User;
import com.cloudtracker.service.UsageService;
import com.cloudtracker.service.DashboardService;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.time.LocalDate;

public class UsageController extends HttpServlet {

    private final UsageService usageService = new UsageService();
    private final DashboardService dashboardService = new DashboardService();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {

        String action = req.getPathInfo();
        User user = (User) req.getSession().getAttribute("user");

        if ("/add".equals(action)) {
            UsageRecord r = new UsageRecord();
            r.setUserId(user.getUserId());
            r.setCloudProvider(req.getParameter("provider"));
            r.setServiceName(req.getParameter("service"));
            r.setHoursUsed(Double.parseDouble(req.getParameter("hours")));
            r.setCostPerHour(Double.parseDouble(req.getParameter("cost")));
            r.setUsageDate(LocalDate.now());

            usageService.addUsage(r);

            resp.sendRedirect(req.getContextPath() + "/dashboard");
        }
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String action = req.getPathInfo();
        User user = (User) req.getSession().getAttribute("user");

        if ("/list".equals(action)) {
            req.setAttribute(
                "usageList",
                dashboardService.getUsageSummary(user.getUserId())
            );

            req.getRequestDispatcher("/usage-list.jsp")
               .forward(req, resp);
        }
    }
}
