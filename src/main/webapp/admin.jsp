
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    String email = (String) session.getAttribute("email");
    String role = (String) session.getAttribute("role");

    if (email == null || !"admin".equalsIgnoreCase(role)) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Admin Dashboard | Eventora</title>

    <link
        href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
        rel="stylesheet">

    <link
        href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css"
        rel="stylesheet">

    <link rel="stylesheet"
        href="${pageContext.request.contextPath}/css/admin.css">
</head>

<body>

    <!-- Sidebar -->
    <aside class="sidebar" id="sidebar">

        <div class="brand">
            <div class="brand-icon">
                <i class="bi bi-calendar-event"></i>
            </div>

            <div class="brand-text">
                <h5>Eventora</h5>
                <small>Management Portal</small>
            </div>
        </div>

        <p class="menu-label">MAIN MENU</p>

        <a href="admin.jsp" class="sidebar-link active">
            <i class="bi bi-grid-1x2"></i>
            <span>Dashboard</span>
        </a>

        <a href="findAllEvents" class="sidebar-link">
            <i class="bi bi-calendar-check"></i>
            <span>Manage Events</span>
        </a>

        <a href="findAllManagers" class="sidebar-link">
            <i class="bi bi-people"></i>
            <span>Event Managers</span>
        </a>

        <div class="sidebar-account">
            <p class="menu-label">ACCOUNT</p>

            <a href="logout" class="sidebar-link logout">
                <i class="bi bi-box-arrow-right"></i>
                <span>Logout</span>
            </a>
        </div>

        <div class="sidebar-footer">
            <span class="status-dot"></span>
            Admin access enabled
        </div>

    </aside>


    <!-- Main Content -->
    <div class="main-content">

        <!-- Topbar -->
        <header class="topbar">

            <div class="topbar-left">

                <button class="mobile-menu-btn"
                    type="button"
                    onclick="toggleSidebar()"
                    aria-label="Toggle navigation">

                    <i class="bi bi-list"></i>
                </button>

                <div>
                    <h5>Admin Dashboard</h5>
                    <small>Event management overview</small>
                </div>

            </div>

            <div class="admin-profile">

                <div class="admin-profile-info">
                    <span class="profile-role">Administrator</span>
                    <small><%= email %></small>
                </div>

                <div class="admin-avatar">
                    <i class="bi bi-person-fill"></i>
                </div>

            </div>

        </header>


        <!-- Dashboard -->
        <main class="dashboard-content">

            <!-- Welcome Banner -->
            <section class="welcome-banner">

                <div class="welcome-content">

                    <span class="welcome-badge">
                        <i class="bi bi-shield-check"></i>
                        ADMINISTRATOR PORTAL
                    </span>

                    <h1>Welcome back, Administrator!</h1>

                    <p>
                        Manage your events, coordinate event managers,
                        and keep everything organized from one convenient
                        dashboard.
                    </p>

                    <a href="findAllEvents" class="welcome-button">
                        Explore Events
                        <i class="bi bi-arrow-right"></i>
                    </a>

                </div>

                <div class="welcome-illustration">
                    <div class="illustration-circle">
                        <i class="bi bi-calendar2-heart"></i>
                    </div>
                </div>

            </section>


            <!-- Section Heading -->
            <section class="section-heading">

                <div>
                    <span class="section-eyebrow">CONTROL CENTER</span>
                    <h2>Quick Management</h2>
                    <p>Choose what you would like to manage today.</p>
                </div>

            </section>


            <!-- Management Cards -->
            <div class="row g-4">

                <!-- Events Card -->
                <div class="col-lg-6">

                    <a href="findAllEvents" class="dashboard-card">

                        <div class="card-top">
                            <div class="card-icon event-icon">
                                <i class="bi bi-calendar-event"></i>
                            </div>

                            <span class="card-arrow">
                                <i class="bi bi-arrow-up-right"></i>
                            </span>
                        </div>

                        <h3>Manage Events</h3>

                        <p>
                            View all events created by event managers,
                            monitor event details, and delete events
                            when necessary.
                        </p>

                        <div class="card-action">
                            View All Events
                            <i class="bi bi-arrow-right"></i>
                        </div>

                    </a>

                </div>


                <!-- Event Managers Card -->
                <div class="col-lg-6">

                    <a href="findAllManagers" class="dashboard-card">

                        <div class="card-top">
                            <div class="card-icon manager-icon">
                                <i class="bi bi-people-fill"></i>
                            </div>

                            <span class="card-arrow">
                                <i class="bi bi-arrow-up-right"></i>
                            </span>
                        </div>

                        <h3>Manage Event Managers</h3>

                        <p>
                            View event managers, update their information,
                            assign events, and remove managers when required.
                        </p>

                        <div class="card-action">
                            Manage Event Managers
                            <i class="bi bi-arrow-right"></i>
                        </div>

                    </a>

                </div>

            </div>


            <!-- Administration Information -->
            <section class="info-panel">

                <div class="info-heading">

                    <div class="info-icon">
                        <i class="bi bi-info-circle"></i>
                    </div>

                    <div>
                        <h3>Administration Overview</h3>
                        <span>Your responsibilities at a glance</span>
                    </div>

                </div>

                <p>
                    As an administrator, you have access to event
                    management and event manager administration.
                    Use the navigation menu or the management cards
                    to access the available features.
                </p>

                <div class="info-footer">
                    <i class="bi bi-check-circle-fill"></i>
                    You are securely logged in as an administrator.
                </div>

            </section>

        </main>


        <!-- Footer -->
        <footer class="footer">
            <span>© 2026 Eventora</span>
            <span>Smart Event Management System</span>
        </footer>

    </div>


    <!-- Bootstrap JS -->
    <script
        src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js">
    </script>


    <!-- Sidebar Script -->
    <script>
        function toggleSidebar() {
            document.getElementById("sidebar").classList.toggle("show");
        }

        document.addEventListener("click", function(event) {
            const sidebar = document.getElementById("sidebar");
            const menuButton = document.querySelector(".mobile-menu-btn");

            if (
                window.innerWidth <= 991 &&
                sidebar.classList.contains("show") &&
                !sidebar.contains(event.target) &&
                !menuButton.contains(event.target)
            ) {
                sidebar.classList.remove("show");
            }
        });
    </script>

</body>
</html>
