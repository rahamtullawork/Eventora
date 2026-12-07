
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Eventora | Login</title>

    <!-- Bootstrap -->
    <link
        href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
        rel="stylesheet">

    <!-- Bootstrap Icons -->
    <link
        href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css"
        rel="stylesheet">

    <!-- External CSS -->
    <link rel="stylesheet"
        href="${pageContext.request.contextPath}/css/login.css">
</head>

<body>

    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg navbar-dark fixed-top">
        <div class="container">

            <a class="navbar-brand" href="index.jsp">
                <span class="brand-icon">
                    <i class="bi bi-calendar-event"></i>
                </span>
                Eventora
            </a>

            <button class="navbar-toggler" type="button"
                data-bs-toggle="collapse"
                data-bs-target="#mainNavbar"
                aria-controls="mainNavbar"
                aria-expanded="false"
                aria-label="Toggle navigation">

                <span class="navbar-toggler-icon"></span>
            </button>

            <div class="collapse navbar-collapse" id="mainNavbar">

                <ul class="navbar-nav ms-auto">

                    <li class="nav-item">
                        <a class="nav-link" href="index.jsp">
                            Home
                        </a>
                    </li>

                    <li class="nav-item">
                        <a class="nav-link" href="registerEvent.jsp">
                            Register Event
                        </a>
                    </li>

                    <li class="nav-item">
                        <a class="nav-link active" href="login.jsp">
                            Login
                        </a>
                    </li>

                </ul>
            </div>
        </div>
    </nav>


    <!-- Login Section -->
    <main class="login-page">

        <div class="login-container">

            <!-- Login Header -->
            <div class="login-header text-center">

                <div class="login-icon">
                    <i class="bi bi-person-lock"></i>
                </div>

                <h1 class="login-title">
                    Welcome Back
                </h1>

                <p class="login-subtitle">
                    Sign in to your Eventora account
                </p>

            </div>


            <!-- Status Message -->
            <%
                String status = (String) request.getAttribute("status");

                if (status != null) {
            %>

                <div class="error-message">
                    <i class="bi bi-exclamation-circle-fill"></i>
                    <span><%= status %></span>
                </div>

            <%
                }
            %>


            <!-- Login Form -->
            <form action="login" method="post">

                <!-- Email -->
                <div class="form-group">

                    <label for="email" class="form-label">
                        Email Address
                    </label>

                    <div class="input-wrapper">

                        <i class="bi bi-envelope input-icon"></i>

                        <input type="email"
                            class="form-control custom-input"
                            id="email"
                            name="email"
                            placeholder="Enter your email address"
                            autocomplete="username"
                            required>

                    </div>
                </div>


                <!-- Password -->
                <div class="form-group">

                    <label for="password" class="form-label">
                        Password
                    </label>

                    <div class="input-wrapper password-box">

                        <i class="bi bi-lock input-icon"></i>

                        <input type="password"
                            class="form-control custom-input password-input"
                            id="password"
                            name="password"
                            placeholder="Enter your password"
                            autocomplete="current-password"
                            required>

                        <button type="button"
                            class="password-toggle"
                            onclick="togglePassword()"
                            aria-label="Show password">

                            <i class="bi bi-eye"></i>
                            <span>Show</span>

                        </button>

                    </div>
                </div>


                <!-- Login Button -->
                <button type="submit" class="btn login-btn w-100">

                    <span>Login to Dashboard</span>
                    <i class="bi bi-arrow-right"></i>

                </button>

            </form>


            <!-- Footer -->
            <div class="login-footer">

                <div class="footer-divider"></div>

                <p>
                    <i class="bi bi-shield-lock"></i>
                    Secure Login
                </p>

                <span>
                    © 2026 Eventora. All Rights Reserved.
                </span>

            </div>

        </div>

    </main>


    <!-- Bootstrap JavaScript -->
    <script
        src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js">
    </script>


    <!-- Password Visibility -->
    <script>
        function togglePassword() {

            const password =
                document.getElementById("password");

            const button =
                document.querySelector(".password-toggle");

            const icon =
                button.querySelector("i");

            const text =
                button.querySelector("span");

            if (password.type === "password") {

                password.type = "text";

                text.textContent = "Hide";

                icon.className = "bi bi-eye-slash";

                button.setAttribute(
                    "aria-label",
                    "Hide password"
                );

            } else {

                password.type = "password";

                text.textContent = "Show";

                icon.className = "bi bi-eye";

                button.setAttribute(
                    "aria-label",
                    "Show password"
                );
            }
        }
    </script>

</body>
</html>
