package com.customer.servlet;

import java.io.IOException;

import com.customer.dao.CustomerDAO;
import com.customer.model.Customer;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/AddCustomerServlet")
public class AddCustomerServlet extends HttpServlet {

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
	        throws ServletException, IOException {

	    // Read data from form
	    String name = request.getParameter("name");
	    String email = request.getParameter("email");
	    String mobile = request.getParameter("mobile");

	    // Empty field validation
	    if (name == null || name.trim().isEmpty() ||
	        email == null || email.trim().isEmpty() ||
	        mobile == null || mobile.trim().isEmpty()) {

	        request.setAttribute("error", "All fields are required.");
	        request.getRequestDispatcher("addCustomer.jsp").forward(request, response);
	        return;
	    }

	    // Email validation
	    if (!email.matches("^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+$")) {

	        request.setAttribute("error", "Invalid email address.");
	        request.getRequestDispatcher("addCustomer.jsp").forward(request, response);
	        return;
	    }

	    // Mobile validation
	    if (!mobile.matches("\\d{10}")) {

	        request.setAttribute("error", "Mobile number must contain exactly 10 digits.");
	        request.getRequestDispatcher("addCustomer.jsp").forward(request, response);
	        return;
	    }

	    // Convert mobile to long
	    long mobileNumber = Long.parseLong(mobile);

	    // Create Customer object
	    Customer customer = new Customer();
	    customer.setName(name);
	    customer.setEmail(email);
	    customer.setMobile(mobileNumber);

	    // Save customer
	    CustomerDAO dao = new CustomerDAO();
	    dao.saveCustomer(customer);

	    response.sendRedirect("ViewCustomerServlet?msg=Customer added successfully");	    }
}