package com.jsp.ibms.controller;

import java.io.IOException;
import java.util.List;

import javax.persistence.EntityManager;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.jsp.ibms.entity.BankTransaction;
import com.jsp.ibms.entity.Users;
import com.jsp.ibms.util.JPAUtil;

@WebServlet("/dashboard")
public class DashboardController extends HttpServlet {

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp)
			throws ServletException, IOException {

		HttpSession session = req.getSession(false);

	
		if (session == null || session.getAttribute("user") == null) {
			resp.sendRedirect("login.jsp");
			return;
		}

		Users user = (Users) session.getAttribute("user");

		EntityManager em = JPAUtil.getEM();

		try {
			
			List<BankTransaction> txList = em.createQuery(
					"FROM BankTransaction t WHERE t.senderId=:id OR t.receiverId=:id ORDER BY t.id DESC",
					BankTransaction.class)
					.setParameter("id", user.getId())
					.setMaxResults(5)
					.getResultList();

			req.setAttribute("recentTx", txList);

			
			Double sent = em.createQuery(
					"SELECT SUM(t.amount) FROM BankTransaction t WHERE t.senderId=:id",
					Double.class)
					.setParameter("id", user.getId())
					.getSingleResult();

		
			Double received = em.createQuery(
					"SELECT SUM(t.amount) FROM BankTransaction t WHERE t.receiverId=:id",
					Double.class)
					.setParameter("id", user.getId())
					.getSingleResult();

			req.setAttribute("sent", sent == null ? 0 : sent);
			req.setAttribute("received", received == null ? 0 : received);

		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			em.close();
		}

		req.getRequestDispatcher("dashboard.jsp").forward(req, resp);
	}
}