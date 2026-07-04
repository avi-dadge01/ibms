package com.jsp.ibms.dao;

import javax.persistence.EntityManager;
import javax.persistence.Query;
import javax.persistence.TypedQuery;

import com.jsp.ibms.entity.Users;
import com.jsp.ibms.util.JPAUtil;

public class UserDao {

	public static Users getUserByEmail(String email) {
	    EntityManager em = JPAUtil.getEM();

	    try {
	        return em.createQuery("FROM Users u WHERE u.email=:email", Users.class)
	                 .setParameter("email", email)
	                 .getSingleResult();
	    } catch (Exception e) {
	        return null;
	    }
	}
	
}
