package com.customer.dao;

import java.util.List;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.Transaction;
import org.hibernate.query.Query;

import com.customer.config.HibernateUtil;
import com.customer.model.Customer;

public class CustomerDAO {

    SessionFactory sf = HibernateUtil.getSessionFactory();

	    public void saveCustomer(Customer customer) {
	
	        Session session = sf.openSession();
	
	        Transaction tx = session.beginTransaction();
	
	        session.persist(customer);
	
	        tx.commit();
	
	        session.close();
	    }
    
	    public List<Customer> getAllCustomers() {
	
	        Session session = sf.openSession();
	
	        Query<Customer> query = session.createQuery("from Customer", Customer.class);
	
	        List<Customer> list = query.getResultList();
	
	        session.close();
	
	        return list;
	    }
	    
	    public void deleteCustomer(int id) {

	        Session session = sf.openSession();

	        Transaction tx = session.beginTransaction();

	        Customer customer = session.find(Customer.class, id);

	        if(customer != null) {
	            session.remove(customer);
	        }

	        tx.commit();

	        session.close();
	    }
	    public void updateCustomer(Customer customer) {

	        Session session = sf.openSession();

	        Transaction tx = session.beginTransaction();

	        session.merge(customer);

	        tx.commit();

	        session.close();
	    }
	    
	    public Customer getCustomerById(int id) {

	        Session session = sf.openSession();

	        Customer customer = session.find(Customer.class, id);

	        session.close();

	        return customer;
	    }
	    
	    public List<Customer> searchCustomer(String name) {

	        Session session = sf.openSession();

	        List<Customer> list = session.createQuery(
	                "FROM Customer WHERE name LIKE :name",
	                Customer.class)
	                .setParameter("name", "%" + name + "%")
	                .list();

	        session.close();

	        return list;
	    }
	    
	    public long getCustomerCount() {

	        Session session = sf.openSession();

	        long count = session.createQuery(
	                "SELECT COUNT(c) FROM Customer c",
	                Long.class)
	                .uniqueResult();

	        session.close();

	        return count;

	    }
	    
	    public List<Customer> getLatestCustomers() {

	        Session session = sf.openSession();

	        List<Customer> list = session.createQuery(
	                "FROM Customer ORDER BY id DESC",
	                Customer.class)
	                .setMaxResults(5)
	                .list();

	        session.close();

	        return list;

	    }
}