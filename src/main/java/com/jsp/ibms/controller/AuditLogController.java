package com.jsp.ibms.controller;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.jsp.ibms.dao.AuditLogDao;
import com.jsp.ibms.entity.AuditLog;

@WebServlet("/audit-logs")
public class AuditLogController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession();
        Object user = session.getAttribute("user");

      
        if (user == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        AuditLogDao dao = new AuditLogDao();
        List<AuditLog> logs = dao.getAllLogs(); 

        req.setAttribute("logs", logs);

        req.getRequestDispatcher("audit_logs.jsp").forward(req, resp);
    }
}