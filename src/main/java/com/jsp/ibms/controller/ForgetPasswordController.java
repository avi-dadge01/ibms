package com.jsp.ibms.controller;

import java.io.IOException;

import javax.persistence.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.jsp.ibms.entity.Users;
import com.jsp.ibms.util.JPAUtil;

@WebServlet(value = "/forget")
public class ForgetPasswordController extends HttpServlet {

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp)
			throws ServletException, IOException {

		String email = req.getParameter("email");
		String pass = req.getParameter("pass");

		EntityManager em = JPAUtil.getEM();
		EntityTransaction et = em.getTransaction();

		try {
			Query query = em.createQuery("FROM Users u WHERE u.email=:email");
			query.setParameter("email", email);

			Users user = (Users) query.getSingleResult();

			// update password
			user.setPassword(pass);

			et.begin();
			em.merge(user);
			et.commit();

			em.close();

			//  REDIRECT AFTER SUCCESS
			resp.sendRedirect("login.jsp");

		} catch (Exception e) {

			req.setAttribute("message", "Invalid Email");
			RequestDispatcher rd = req.getRequestDispatcher("forget.jsp");
			rd.forward(req, resp);
		}
	}
}