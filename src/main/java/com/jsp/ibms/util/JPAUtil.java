package com.jsp.ibms.util;

import javax.persistence.EntityManager;
import javax.persistence.EntityManagerFactory;
import javax.persistence.Persistence;

public class JPAUtil {
	// to get connection during class loading
	// private -> can make it null
	private static EntityManagerFactory emf = Persistence.createEntityManagerFactory("pg") ;
	
	// no need of object as its utility class
	private JPAUtil() {
	}
	
	public static EntityManager getEM() {
		return emf.createEntityManager() ;
	}
	
}
