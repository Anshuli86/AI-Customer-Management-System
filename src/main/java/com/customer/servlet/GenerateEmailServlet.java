package com.customer.servlet;

import java.io.IOException;

import com.customer.ai.AIService;
import com.customer.dao.CustomerDAO;
import com.customer.model.Customer;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/GenerateEmailServlet")
public class GenerateEmailServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));

        String emailType = request.getParameter("emailType");

        CustomerDAO dao = new CustomerDAO();

        Customer customer = dao.getCustomerById(id);

        AIService ai = new AIService();

        String email = ai.generateEmail(
                customer.getName(),
                emailType
        );

        request.setAttribute("customer", customer);

        request.setAttribute("email", email);

        request.getRequestDispatcher("aiEmail.jsp")
               .forward(request, response);

    }

}