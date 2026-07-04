package com.jsp.ibms.dao;

import com.jsp.ibms.entity.AuditLog;
import com.jsp.ibms.util.JPAUtil;

import java.util.List;

import javax.persistence.EntityManager;
import javax.persistence.EntityTransaction;

public class AuditLogDao {

    public void saveLog(AuditLog log) {

        EntityManager em = JPAUtil.getEM();
        EntityTransaction tx = em.getTransaction();

        try {
            tx.begin();
            em.persist(log);
            tx.commit();
        } catch (Exception e) {
            if (tx.isActive()) tx.rollback();
            e.printStackTrace();
        } finally {
            em.close();
        }
    }
    
    public List<AuditLog> getAllLogs() {

        EntityManager em = JPAUtil.getEM();

        try {
            return em.createQuery("FROM AuditLog ORDER BY timestamp DESC", AuditLog.class)
                     .getResultList();
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        } finally {
            em.close();
        }
    }
}