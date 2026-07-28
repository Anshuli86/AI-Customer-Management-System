<%@ page language="java"
         contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"%>

<!DOCTYPE html>

<html>

<head>

    <meta charset="UTF-8">

    <title>Admin Login</title>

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
            --lightgray: #C0B7B8;

        }

        body {

            background: var(--background);
            font-family: "Segoe UI", sans-serif;

        }

        .card {

            width: 400px;

            margin: 80px auto;

            border: none;

            border-radius: 18px;

            box-shadow: 0px 5px 15px rgba(0,0,0,0.08);

        }

        .card-header {

            background: var(--black);

            color: white;

            text-align: center;

            padding: 20px;

            border-radius: 18px 18px 0 0;

        }

        .btn-login {

            background: var(--primary);

            color: black;

            border: none;

            width: 100%;

        }

        .btn-login:hover {

            background: #D88D67;

        }

    </style>

</head>

<body>

    <div class="card">

        <div class="card-header">

            <h3>

                <i class="bi bi-person-circle"></i>

                Admin Login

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

            <form action="LoginServlet"
                  method="post">

                <div class="mb-3">

                    <label class="form-label">

                        Username

                    </label>

                    <input type="text"
                           name="username"
                           class="form-control"
                           required>

                </div>

                <div class="mb-3">

                    <label class="form-label">

                        Password

                    </label>

                    <input type="password"
                           name="password"
                           class="form-control"
                           required>

                </div>

                <button type="submit"
                        class="btn btn-login">

                    <i class="bi bi-box-arrow-in-right"></i>

                    Login

                </button>

            </form>

        </div>

    </div>

</body>

</html>