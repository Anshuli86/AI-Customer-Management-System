<%@ page language="java"
         contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"%>

<!DOCTYPE html>

<html>

<head>

    <meta charset="UTF-8">

    <title>Add Customer</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <!-- Bootstrap Icons -->
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

    <style>

        :root {

            --black: #1E1E1E;
            --background: #F7F2EF;
            --primary: #EFA078;
            --secondary: #F9DDD0;
            --lightgray: #C0B7B8;
            --darkgray: #A29193;
            --white: #FFFFFF;
            --text: #2F2F2F;

        }

        body {

            background: var(--background);
            font-family: "Segoe UI", sans-serif;

        }

        .card {

            width: 500px;

            margin: 50px auto;

            border: none;

            border-radius: 20px;

            box-shadow: 0px 5px 15px rgba(0,0,0,0.08);

        }

        .card-header {

            background: var(--black);

            color: white;

            text-align: center;

            border-radius: 20px 20px 0 0;

            padding: 20px;

        }

        .btn-save {

            background: var(--primary);

            color: black;

            border: none;

        }

        .btn-save:hover {

            background: #D88D67;

        }

        .btn-home {

            background: var(--lightgray);

            color: black;

            border: none;

        }

    </style>

</head>

<body>

    <div class="card">

        <div class="card-header">

            <h3>

                <i class="bi bi-person-plus-fill"></i>

                Add Customer

            </h3>

        </div>

        <div class="card-body">

            <%
                String error = (String) request.getAttribute("error");

                if (error != null) {
            %>

                <div class="alert alert-danger">

                    <%= error %>

                </div>

            <%
                }
            %>

            <form action="AddCustomerServlet"
                  method="post">

                <div class="mb-3">

                    <label class="form-label">

                        Name

                    </label>

                    <input type="text"
                           name="name"
                           class="form-control"
                           required>

                </div>

                <div class="mb-3">

                    <label class="form-label">

                        Email

                    </label>

                    <input type="email"
                           name="email"
                           class="form-control"
                           required>

                </div>

                <div class="mb-3">

                    <label class="form-label">

                        Mobile

                    </label>

                    <input type="text"
                           name="mobile"
                           class="form-control"
                           maxlength="10"
                           required>

                </div>

                <div class="text-center">

                    <button type="submit"
                            class="btn btn-save">

                        <i class="bi bi-check-circle-fill"></i>

                        Save Customer

                    </button>

                    <a href="index.jsp"
                       class="btn btn-home">

                        <i class="bi bi-house-fill"></i>

                        Home

                    </a>

                </div>

            </form>

        </div>

    </div>

</body>

</html>