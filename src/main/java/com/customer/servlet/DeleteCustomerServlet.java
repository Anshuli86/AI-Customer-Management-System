package com.customer.servlet;

import java.io.IOException;

import com.customer.dao.CustomerDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/DeleteCustomerServlet")
public class DeleteCustomerServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));

        CustomerDAO dao = new CustomerDAO();

        dao.deleteCustomer(id);

        response.sendRedirect("ViewCustomerServlet?msg=Customer deleted successfully");        }
}