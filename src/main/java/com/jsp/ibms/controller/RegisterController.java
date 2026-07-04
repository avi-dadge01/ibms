package com.jsp.ibms.controller;

import javax.persistence.EntityManager;
import javax.persistence.EntityTransaction;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.jsp.ibms.entity.Users;
import com.jsp.ibms.util.JPAUtil;

	
import org.mindrot.jbcrypt.BCrypt;

@WebServlet(value = "/register")
public class RegisterController extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp)
			throws javax.servlet.ServletException, java.io.IOException {

		String name = req.getParameter("name");
		String email = req.getParameter("email");
		String password = req.getParameter("password");

		
		String hashedPassword = BCrypt.hashpw(password, BCrypt.gensalt());

		EntityManager em = JPAUtil.getEM();
		EntityTransaction et = em.getTransaction();

		Users users = new Users();
		users.setName(name);
		users.setEmail(email);

		
		users.setPassword(hashedPassword);

		users.setBalance(1000);

		et.begin();
		em.persist(users);
		et.commit();

		em.close();

		resp.sendRedirect("login.jsp");
	}
}