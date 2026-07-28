<%@ page language="java"
         contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"%>

<%@ page import="com.customer.model.Admin" %>
<%@ page import="com.customer.dao.CustomerDAO" %>
<%@ page import="java.util.List" %>
<%@ page import="com.customer.model.Customer" %>

<%
    if (session.getAttribute("admin") == null) {

        response.sendRedirect("login.jsp");
        return;

    }

    Admin admin = (Admin) session.getAttribute("admin");
    
    CustomerDAO dao = new CustomerDAO();
	long totalCustomers = dao.getCustomerCount();
    
    List<Customer> latestCustomers = dao.getLatestCustomers();
%>


<!DOCTYPE html>

<html>

<head>

    <meta charset="UTF-8">

    <title>Customer Management System</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <!-- Bootstrap Icons -->
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

    <style>

        :root{

            --black:#1E1E1E;
            --background:#F7F2EF;
            --primary:#EFA078;
            --secondary:#F9DDD0;
            --lightgray:#C0B7B8;
            --darkgray:#A29193;
            --white:#FFFFFF;
            --text:#2F2F2F;

        }

        *{

            margin:0;
            padding:0;
            box-sizing:border-box;

        }

        body{

            font-family:"Segoe UI",sans-serif;
            background:var(--background);

        }

        /* Sidebar */

        .sidebar{

            position:fixed;
            width:240px;
            height:100vh;

            background:var(--black);

        }

        .logo{

            color:var(--primary);

            text-align:center;

            padding:30px;

            font-size:28px;
            font-weight:bold;

        }

        .sidebar a{

            display:block;

            color:white;

            text-decoration:none;

            padding:16px 25px;

            transition:.3s;

        }

        .sidebar a:hover{

            background:var(--primary);

            color:black;

        }

        /* Main */

        .main{

            margin-left:240px;

            padding:35px;

        }

        /* Navbar */

        .navbar-custom{

            background:white;

            padding:18px 25px;

            border-radius:15px;

            display:flex;

            justify-content:space-between;

            align-items:center;

            box-shadow:0px 4px 12px rgba(0,0,0,.08);

        }

        /* Cards */

        .card{

            border:none;

            border-radius:18px;

            box-shadow:0px 5px 15px rgba(0,0,0,.08);

        }

        .card1{

            background:var(--primary);

        }

        .card2{

            background:var(--secondary);

        }

        .card3{

            background:var(--lightgray);

        }

        .btn-add{

            background:var(--primary);

            color:black;

            border:none;

            padding:10px 20px;

            border-radius:8px;

            text-decoration:none;

            font-weight:600;

        }

        .btn-add:hover{

            background:#D88D67;

        }

    </style>

</head>

<body>

    <!-- Sidebar -->

    <div class="sidebar">

        <div class="logo">

            CMS

        </div>

        <a href="index.jsp">

            <i class="bi bi-house-door-fill"></i>

            Dashboard

        </a>

        <a href="addCustomer.jsp">

            <i class="bi bi-person-plus-fill"></i>

            Add Customer

        </a>

        <a href="ViewCustomerServlet">

            <i class="bi bi-people-fill"></i>

            View Customers

        </a>

        <a href="LogoutServlet">

            <i class="bi bi-box-arrow-right"></i>

            Logout

        </a>

    </div>

    <!-- Main Content -->

    <div class="main">

        <div class="navbar-custom">

            <div>

                <h3>

                    Customer Management System

                </h3>

                <small class="text-muted">

                    Welcome,
                    <%= admin.getUsername() %>

                </small>

            </div>

            <a href="addCustomer.jsp"
               class="btn-add">

                <i class="bi bi-person-plus-fill"></i>

                Add Customer

            </a>

        </div>

        <div class="row mt-4">

           <div class="col-md-4">

			    <div class="card card1 p-4">
			
			        <h5>Total Customers</h5>
			
			        <h2><%= totalCustomers %></h2>
			
			    </div>

	      </div>

            <div class="col-md-4">

                <div class="card card2 p-4">

                    <h5>Active Customers</h5>

                    <h2>18</h2>

                </div>

            </div>

            <div class="col-md-4">

                <div class="card card3 p-4">

                    <h5>New Customers</h5>

                    <h2>7</h2>

                </div>

            </div>

        </div>
        
        <div class="card mt-4 p-4">

    <h4>Latest Customers</h4>

    <table class="table table-hover">

        <tr>

            <th>ID</th>
            <th>Name</th>
            <th>Email</th>

        </tr>

        <%

            for(Customer c : latestCustomers){

        %>

        <tr>

            <td><%= c.getId() %></td>

            <td><%= c.getName() %></td>

            <td><%= c.getEmail() %></td>

        </tr>

        <%

            }

        %>

    </table>

</div>


    </div>

</body>

</html>