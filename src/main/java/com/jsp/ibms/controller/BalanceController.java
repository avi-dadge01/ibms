package com.jsp.ibms.controller;

import java.io.IOException;

import javax.persistence.EntityManager;
import javax.persistence.TypedQuery;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.jsp.ibms.entity.Users;
import com.jsp.ibms.util.JPAUtil;

@WebServlet(value = "/balance")
public class BalanceController extends HttpServlet {

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp)
			throws ServletException, IOException {

		//  Session Check
		HttpSession session = req.getSession(false);

		if (session == null || session.getAttribute("user") == null) {
			resp.sendRedirect("login.jsp");
			return;
		}

		// Get user from session
		Users user = (Users) session.getAttribute("user");

		// Fetch latest user data from DB
		EntityManager em = JPAUtil.getEM();

		TypedQuery<Users> query = em.createQuery(
				"FROM Users u WHERE u.email = :email", Users.class);

		query.setParameter("email", user.getEmail());

		Users updatedUser = query.getSingleResult();

		//  Update session with latest data
		session.setAttribute("user", updatedUser);

		//  Redirect to JSP
		resp.sendRedirect("balance.jsp");
	}
}