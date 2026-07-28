package com.customer.config;

import java.util.HashMap;
import java.util.Map;

import org.hibernate.SessionFactory;
import org.hibernate.boot.Metadata;
import org.hibernate.boot.MetadataSources;
import org.hibernate.boot.registry.StandardServiceRegistry;
import org.hibernate.boot.registry.StandardServiceRegistryBuilder;
import org.hibernate.cfg.Environment;

import com.customer.model.Admin;
import com.customer.model.Customer;

public class HibernateUtil {
	
	 private static SessionFactory sessionFactory;

	    public static SessionFactory getSessionFactory() {

	        if (sessionFactory == null) {

	            Map<String, Object> settings = new HashMap<>();

	            // Database Connection
	            settings.put(Environment.JAKARTA_JDBC_DRIVER, "com.mysql.cj.jdbc.Driver");
	            settings.put(Environment.JAKARTA_JDBC_URL, "jdbc:mysql://localhost:3306/customerdb");
	            settings.put(Environment.JAKARTA_JDBC_USER, "root");
	            settings.put(Environment.JAKARTA_JDBC_PASSWORD, "root");

	            // Hibernate Properties
	            settings.put(Environment.DIALECT, "org.hibernate.dialect.MySQLDialect");
	            settings.put(Environment.HBM2DDL_AUTO, "update");
	            settings.put(Environment.SHOW_SQL, "true");

	            StandardServiceRegistry registry =
	                    new StandardServiceRegistryBuilder()
	                            .applySettings(settings)
	                            .build();

	            MetadataSources sources = new MetadataSources(registry);
	            sources.addAnnotatedClass(Customer.class);
	            sources.addAnnotatedClass(Admin.class);
	            

	            Metadata metadata = sources.getMetadataBuilder().build();

	            sessionFactory = metadata.getSessionFactoryBuilder().build();
	        }

	        return sessionFactory;
	    }

}
