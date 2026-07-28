package com.customer.servlet;

import java.io.IOException;
import java.util.List;

import com.customer.dao.CustomerDAO;
import com.customer.model.Customer;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/ViewCustomerServlet")
public class ViewCustomerServlet extends HttpServlet {

	@Override
	protected void doGet(HttpServletRequest request,
	                     HttpServletResponse response)
	        throws ServletException, IOException {

	    CustomerDAO dao = new CustomerDAO();

	    String keyword = request.getParameter("keyword");

	    List<Customer> list;

	    if (keyword == null || keyword.trim().isEmpty()) {

	        list = dao.getAllCustomers();

	    } else {

	        list = dao.searchCustomer(keyword);

	    }

	    String msg = request.getParameter("msg");

	    request.setAttribute("list", list);
	    request.setAttribute("msg", msg);

	    request.getRequestDispatcher("viewCustomers.jsp")
	           .forward(request, response);

	}
}