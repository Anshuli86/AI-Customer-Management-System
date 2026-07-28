package com.customer.dao;

import org.hibernate.Session;
import org.hibernate.SessionFactory;

import com.customer.config.HibernateUtil;
import com.customer.model.Admin;

public class AdminDAO {

    private SessionFactory sf = HibernateUtil.getSessionFactory();

    public Admin login(String username, String password) {

        Session session = sf.openSession();

        Admin admin = session.createQuery(
                "FROM Admin WHERE username = :username AND password = :password",
                Admin.class)
                .setParameter("username", username)
                .setParameter("password", password)
                .uniqueResult();

        session.close();

        return admin;

    }

}