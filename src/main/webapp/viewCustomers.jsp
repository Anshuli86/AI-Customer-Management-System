<%@ page import="java.util.List" %>
<%@ page import="com.customer.model.Customer" %>

<%
	String msg = (String) request.getAttribute("msg");
%>

<!DOCTYPE html>

<html>

<head>

	<meta charset="UTF-8">

	<title>View Customers</title>

	<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
		  rel="stylesheet">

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

		}

		body{

			background:var(--background);
			font-family:"Segoe UI",sans-serif;

		}

		.container{

			margin-top:40px;

		}

		.card{

			border:none;
			border-radius:18px;
			box-shadow:0 5px 15px rgba(0,0,0,.08);

		}

		.header{

			display:flex;
			justify-content:space-between;
			align-items:center;
			margin-bottom:25px;

		}

		.search-box{

			width:350px;

		}

		.table th{

			background:var(--lightgray);
			text-align:center;

		}

		.table td{

			text-align:center;
			vertical-align:middle;

		}

		.btn-add{

			background:var(--primary);
			color:black;
			border:none;

		}

		.btn-add:hover{

			background:#D88D67;

		}

		.btn-edit{

			background:var(--secondary);
			color:black;
			border:none;

		}

		.btn-delete{

			background:var(--darkgray);
			color:white;
			border:none;

		}

	</style>

</head>

<body>

	<div class="container">

		<div class="card p-4">

			<div class="header">

				<h3>Customer List</h3>

				<a href="addCustomer.jsp"
				   class="btn btn-add">

					<i class="bi bi-person-plus-fill"></i>

					Add Customer

				</a>

			</div>

			<%

				if("added".equals(msg)){

			%>

				<div class="alert alert-success alert-dismissible fade show">

					<strong>Success!</strong> Customer Added Successfully.

					<button type="button"
							class="btn-close"
							data-bs-dismiss="alert"></button>

				</div>

			<%

				}else if("updated".equals(msg)){

			%>

				<div class="alert alert-success alert-dismissible fade show">

					<strong>Success!</strong> Customer Updated Successfully.

					<button type="button"
							class="btn-close"
							data-bs-dismiss="alert"></button>

				</div>

			<%

				}else if("deleted".equals(msg)){

			%>

				<div class="alert alert-success alert-dismissible fade show">

					<strong>Success!</strong> Customer Deleted Successfully.

					<button type="button"
							class="btn-close"
							data-bs-dismiss="alert"></button>

				</div>

			<%

				}

			%>

			<form action="ViewCustomerServlet"
				  method="get"
				  class="mb-4">

				<div class="input-group search-box">

					<input type="text"
						   name="keyword"
						   class="form-control"
						   placeholder="Search by Name">

					<button type="submit"
							class="btn btn-add">

						<i class="bi bi-search"></i>

						Search

					</button>

				</div>

			</form>

			<table class="table table-hover">

				<thead>

					<tr>

						<th>ID</th>

						<th>Name</th>

						<th>Email</th>

						<th>Mobile</th>

						<th>Action</th>

					</tr>

				</thead>

				<tbody>

					<%

						List<Customer> list =
								(List<Customer>) request.getAttribute("list");

						for(Customer c : list){

					%>

					<tr>

						<td><%= c.getId() %></td>

						<td><%= c.getName() %></td>

						<td><%= c.getEmail() %></td>

						<td><%= c.getMobile() %></td>

						<td>

							<a href="EditCustomerServlet?id=<%= c.getId() %>"
							   class="btn btn-edit btn-sm">

								<i class="bi bi-pencil-fill"></i>

								Edit

							</a>

							<a href="DeleteCustomerServlet?id=<%= c.getId() %>"
							   class="btn btn-delete btn-sm"
							   onclick="return confirm('Are you sure you want to delete this customer?')">

								<i class="bi bi-trash-fill"></i>

								Delete

							</a>
							<form action="GenerateEmailServlet"
						      method="post"
						      class="d-inline ms-2">

								<input type="hidden"
								name="id"
								value="<%= c.getId() %>">

								<select name="emailType"
						        class="form-select form-select-sm d-inline-block"
						        style="width:140px;">

									<option value="Welcome">

										Welcome

									</option>

									<option value="Promotion">

										Promotion

									</option>

									<option value="Follow-up">

										Follow-up

									</option>

								</select>

								<button type="submit"
										class="btn btn-warning btn-sm">

									AI Email

								</button>

							</form>

						</td>

					</tr>

					<%

						}

					%>

				</tbody>

			</table>

			<div class="text-center mt-4">

				<a href="index.jsp"
				   class="btn btn-secondary">

					<i class="bi bi-house-fill"></i>

					Home

				</a>

			</div>

		</div>

	</div>

	<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>

</html>