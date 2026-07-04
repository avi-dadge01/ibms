package com.jsp.ibms.controller;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.jsp.ibms.dao.UserDao;
import com.jsp.ibms.entity.Users;

import com.jsp.ibms.dao.AuditLogDao;
import com.jsp.ibms.entity.AuditLog;

import org.mindrot.jbcrypt.BCrypt;

@WebServlet(value = "/login")
public class LoginController extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp)
			throws ServletException, IOException {

		String email = req.getParameter("email");
		String pass = req.getParameter("password");

		Users user = UserDao.getUserByEmail(email);

		HttpSession session = req.getSession();

		// 🔐 Capture IP & Device
		String ip = req.getRemoteAddr();
		String device = req.getHeader("User-Agent");

		AuditLogDao auditDao = new AuditLogDao();

		if (user != null && BCrypt.checkpw(pass, user.getPassword())) {

			session.setAttribute("user", user);
			session.setAttribute("name", user.getName());

			// ✅ SUCCESS LOG
			AuditLog log = new AuditLog();
			log.setUserId(user.getId());
			log.setAction("LOGIN");
			log.setStatus("SUCCESS");
			log.setIpAddress(ip);
			log.setDeviceInfo(device);

			auditDao.saveLog(log);

			resp.sendRedirect("dashboard");

		} else {

			session.setAttribute("message", "Invalid Credentials");

			// ❌ FAILED LOG
			AuditLog log = new AuditLog();
			log.setUserId(0); // unknown user
			log.setAction("LOGIN");
			log.setStatus("FAILED");
			log.setIpAddress(ip);
			log.setDeviceInfo(device);

			auditDao.saveLog(log);

			RequestDispatcher rd = req.getRequestDispatcher("login.jsp");
			rd.forward(req, resp);
		}
	}
}