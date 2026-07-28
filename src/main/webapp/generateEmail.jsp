<%@ page import="com.customer.dao.CustomerDAO" %>
<%@ page import="com.customer.model.Customer" %>

<%
    int id = Integer.parseInt(request.getParameter("id"));

    CustomerDAO dao = new CustomerDAO();

    Customer customer = dao.getCustomerById(id);
%>

<!DOCTYPE html>

<html>

<head>

    <meta charset="UTF-8">

    <title>Generate AI Email</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <style>

        :root{

            --black:#1E1E1E;
            --background:#F7F2EF;
            --primary:#EFA078;
            --secondary:#F9DDD0;
            --lightgray:#C0B7B8;

        }

        body{

            background:var(--background);
            font-family:"Segoe UI",sans-serif;

        }

        .card{

            max-width:700px;

            margin:50px auto;

            border:none;

            border-radius:18px;

            box-shadow:0px 5px 15px rgba(0,0,0,.1);

        }

        .btn-custom{

            background:var(--primary);

            color:black;

            border:none;

        }

        .btn-custom:hover{

            background:#D88D67;

        }

    </style>

</head>

<body>

<div class="card p-4">

    <h2 class="mb-4">

         Generate AI Email

    </h2>

    <table class="table">

        <tr>

            <th>Name</th>

            <td><%= customer.getName() %></td>

        </tr>

        <tr>

            <th>Email</th>

            <td><%= customer.getEmail() %></td>

        </tr>

        <tr>

            <th>Mobile</th>

            <td><%= customer.getMobile() %></td>

        </tr>

    </table>

    <form action="GenerateEmailServlet"
          method="post">

        <input type="hidden"
               name="id"
               value="<%= customer.getId() %>">

        <label class="form-label">

            Select Email Type

        </label>

        <select name="type"
                class="form-select mb-4">

            <option value="welcome">

                Welcome Email

            </option>

            <option value="followup">

                Follow-up Email

            </option>

            <option value="promotion">

                Promotional Email

            </option>

            <option value="thankyou">

                Thank You Email

            </option>

        </select>

        <button class="btn btn-custom">

             Generate Email

        </button>

        <a href="ViewCustomerServlet"
           class="btn btn-secondary">

            Back

        </a>

    </form>

</div>

</body>

</html>