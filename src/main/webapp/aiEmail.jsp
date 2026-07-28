<%@ page import="com.customer.model.Customer" %>

<%
	Customer customer = (Customer) request.getAttribute("customer");

	String email = (String) request.getAttribute("email");
%>

<!DOCTYPE html>

<html>

<head>

	<meta charset="UTF-8">

	<title>AI Generated Email</title>

	<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
		  rel="stylesheet">

	<style>

		body{

			background:#F7F2EF;

			font-family:"Segoe UI",sans-serif;

		}

		.card{

			max-width:900px;

			margin:40px auto;

			border:none;

			border-radius:18px;

			box-shadow:0 5px 15px rgba(0,0,0,.10);

		}

		pre{

			white-space:pre-wrap;

			font-size:16px;

			line-height:1.7;

			background:#ffffff;

			padding:20px;

			border-radius:10px;

			border:1px solid #ddd;

		}

		.btn-custom{

			background:#EFA078;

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

		<h2>

			AI Generated Email

		</h2>

		<hr>

		<h5>

			Customer Name :
			<%= customer.getName() %>

		</h5>

		<h6>

			Email :
			<%= customer.getEmail() %>

		</h6>

		<br>

		<pre><%= email %></pre>

		<div class="mt-4">

			<a href="ViewCustomerServlet"
			   class="btn btn-custom">

				Back to Customers

			</a>

		</div>

	</div>

</body>

</html>