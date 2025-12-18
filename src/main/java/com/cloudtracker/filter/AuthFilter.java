package com.cloudtracker.filter;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

public class AuthFilter implements Filter {

    public void doFilter(ServletRequest req, ServletResponse res, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest r = (HttpServletRequest) req;
        HttpSession session = r.getSession(false);

        boolean loggedIn = session != null && session.getAttribute("user") != null;
        boolean authPage = r.getRequestURI().contains("login") || r.getRequestURI().contains("register");

        if (loggedIn || authPage) {
            chain.doFilter(req, res);
        } else {
            ((HttpServletResponse) res).sendRedirect("login.jsp");
        }
    }
}
