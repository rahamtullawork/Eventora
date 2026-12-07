
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Eventora | Smart Event Management System</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css"
          rel="stylesheet">
	<link rel="stylesheet" href="css/landing.css">

    
</head>

<body>

    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg">
        <div class="container">

            <a class="navbar-brand" href="index.jsp">
                <i class="bi bi-calendar-event"></i>
                Eventora
            </a>

            <button class="navbar-toggler" type="button"
                    data-bs-toggle="collapse"
                    data-bs-target="#navbarMenu">
                <span class="navbar-toggler-icon"></span>
            </button>

            <div class="collapse navbar-collapse" id="navbarMenu">

                <ul class="navbar-nav ms-auto align-items-lg-center">

                    <li class="nav-item">
                        <a class="nav-link" href="#home">Home</a>
                    </li>

                    <li class="nav-item">
                        <a class="nav-link" href="#features">Features</a>
                    </li>

                    <li class="nav-item">
                        <a class="nav-link" href="registerEvent.jsp">
                            Register Event
                        </a>
                    </li>

                    <li class="nav-item ms-lg-3 mt-2 mt-lg-0">
                        <a href="login.jsp" class="btn-primary-custom">
                            Login
                            <i class="bi bi-arrow-right"></i>
                        </a>
                    </li>

                </ul>

            </div>
        </div>
    </nav>

    <section class="hero" id="home">

        <div class="container">

            <div class="row align-items-center">

                <div class="col-lg-7">

                    <div class="hero-content">

                        <span class="hero-badge">
                            <i class="bi bi-stars"></i>
                            Smart Event Management
                        </span>

                        <h1>
                            Plan Events.<br>
                            Manage Everything<br>
                            <span>In One Place.</span>
                        </h1>

                        <p>
                            Eventora is a simple and efficient event management
                            platform designed to help organize events, manage
                            event details, and coordinate event activities
                            through one centralized system.
                        </p>

                        <div class="hero-buttons">

                            <a href="registerEvent.jsp"
                               class="btn-primary-custom">
                                <i class="bi bi-calendar-plus"></i>
                                Register an Event
                            </a>

                            <a href="login.jsp"
                               class="btn-outline-custom">
                                Login to Dashboard
                            </a>

                        </div>

                    </div>

                </div>


                <div class="col-lg-5">

                    <div class="hero-visual">

                        <div class="hero-icon">
                            <i class="bi bi-calendar2-check"></i>
                        </div>

                        <h4>Make Every Event Organized</h4>

                        <p>
                            Manage event information, assignments,
                            and activities with ease.
                        </p>

                    </div>

                </div>

            </div>

        </div>

    </section>


    <!-- Features Section -->
    <section class="features" id="features">

        <div class="container">

            <div class="section-title">

                <h2>Everything You Need to Manage Events</h2>

                <p>
                    Simple tools to organize and manage your event activities.
                </p>

            </div>


            <div class="row g-4">

                <div class="col-md-4">

                    <div class="feature-card">

                        <div class="feature-icon">
                            <i class="bi bi-calendar2-event"></i>
                        </div>

                        <h5>Event Management</h5>

                        <p>
                            Create, update, and manage event details
                            from a centralized platform.
                        </p>

                    </div>

                </div>


                <div class="col-md-4">

                    <div class="feature-card">

                        <div class="feature-icon">
                            <i class="bi bi-people"></i>
                        </div>

                        <h5>Manager Coordination</h5>

                        <p>
                            Organize event managers and assign events
                            to the appropriate managers.
                        </p>

                    </div>

                </div>


                <div class="col-md-4">

                    <div class="feature-card">

                        <div class="feature-icon">
                            <i class="bi bi-shield-check"></i>
                        </div>

                        <h5>Role-Based Access</h5>

                        <p>
                            Separate access for administrators and
                            event managers to manage their activities.
                        </p>

                    </div>

                </div>

            </div>

        </div>

    </section>


    <!-- Call to Action -->
    <section class="cta-section">

        <div class="container">

            <div class="cta-box">

                <h2>Ready to Manage Your Events?</h2>

                <p>
                    Get started with Eventora and organize your
                    event activities in one place.
                </p>

                <a href="registerEvent.jsp" class="btn-white">
                    Get Started
                    <i class="bi bi-arrow-right"></i>
                </a>

            </div>

        </div>

    </section>


    <!-- Footer -->
    <footer>

        <div class="container">

            <p class="mb-0">
                © 2026 <strong>Eventora</strong> –
                Smart Event Management System.
                All rights reserved.
            </p>

        </div>

    </footer>


    <!-- Bootstrap JavaScript -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js">
    </script>

</body>
</html>
