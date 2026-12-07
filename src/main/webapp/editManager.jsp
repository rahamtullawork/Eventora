<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.mvc.model.EventManager"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Edit Manager | Eventora</title>

<link
    href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
    rel="stylesheet">
<link
    href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css"
    rel="stylesheet">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/editManager.css">
</head>

<body>

    <%
    String email = (String) session.getAttribute("email");
    String role = (String) session.getAttribute("role");

    if (email == null || !"admin".equals(role)) {
        response.sendRedirect("login.jsp");
        return;
    }

    EventManager m = (EventManager) request.getAttribute("manager");

    if (m == null || m.getId() == 0) {
        response.sendRedirect("findAllManagers");
        return;
    }
    %>

    <!-- Sidebar -->
    <div class="sidebar" id="sidebar">
        <div class="brand">
            <i class="bi bi-calendar-event-fill"></i> Eventora
        </div>

        <div class="menu-label">Main Menu</div>

        <a href="admin.jsp">
            <i class="bi bi-grid"></i> Dashboard
        </a> 
        <a href="findAllEvents">
            <i class="bi bi-calendar3"></i> Manage Events
        </a> 
        <a href="findAllManagers" class="active">
            <i class="bi bi-people"></i> Manage Managers
        </a>

        <div class="menu-label mt-4">Account</div>
        <a href="logout" class="logout-link">
            <i class="bi bi-box-arrow-right"></i> Logout
        </a>
    </div>

    <!-- Main Content -->
    <div class="main-content">

        <!-- Topbar -->
        <div class="topbar">
            <div class="topbar-left">
                <button class="menu-toggle" type="button" onclick="toggleSidebar()" aria-label="Toggle navigation">
                    <i class="bi bi-list"></i>
                </button>
                <h6>Edit Manager</h6>
            </div>

            <div class="profile">
                <div class="profile-info text-end d-none d-sm-block">
                    <div class="profile-role">Administrator</div>
                    <small class="profile-email"><%= email %></small>
                </div>
                <div class="profile-icon">
                    <i class="bi bi-person-fill"></i>
                </div>
            </div>
        </div>

        <!-- Page Content -->
        <div class="page-content">

            <!-- Breadcrumb -->
            <div class="breadcrumb-custom">
                <a href="admin.jsp">Dashboard</a> 
                <span class="mx-2">/</span> 
                <a href="findAllManagers">Manage Managers</a> 
                <span class="mx-2">/</span> 
                <span class="active">Edit Manager</span>
            </div>

            <div class="page-heading">
                <div>
                    <h3>Edit Event Manager</h3>
                    <p>Update the manager's account information.</p>
                </div>
            </div>

            <!-- Edit Form Card -->
            <div class="form-card">
                <div class="form-card-header">
                    <div class="form-icon">
                        <i class="bi bi-person-gear"></i>
                    </div>
                    <div>
                        <h5>Manager Information</h5>
                        <p>Modify the manager's personal and contact details.</p>
                    </div>
                </div>

                <form action="updateManager" method="post" id="editManagerForm">
                    <input type="hidden" name="id" value="<%= m.getId() %>">

                    <div class="mb-3">
                        <label class="form-label" for="name">
                            Full Name <span class="text-amber">*</span>
                        </label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="bi bi-person"></i></span> 
                            <input type="text" class="form-control" id="name" name="name"
                                value="<%= m.getName() %>" maxlength="100" required>
                        </div>
                    </div>

                    <div class="mb-3">
                        <label class="form-label" for="email">
                            Email Address <span class="text-amber">*</span>
                        </label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="bi bi-envelope"></i></span> 
                            <input type="email" class="form-control" id="email" name="email"
                                value="<%= m.getEmail() %>" required>
                        </div>
                        <small class="form-text text-muted">This email address is used for the manager's account.</small>
                    </div>

                    <div class="mb-3">
                        <label class="form-label" for="mobile">
                            Mobile Number <span class="text-amber">*</span>
                        </label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="bi bi-telephone"></i></span> 
                            <input type="tel" class="form-control" name="mobile" id="mobile"
                                value="<%= m.getMobile() %>" pattern="[0-9]{10,15}" maxlength="15"
                                inputmode="numeric" placeholder="Enter mobile number" required>
                        </div>
                        <small class="form-text text-muted">Enter a valid mobile number (10 to 15 digits).</small>
                    </div>

                    <div class="form-actions">
                        <a href="findAllManagers" class="btn btn-outline-secondary"> 
                            <i class="bi bi-arrow-left me-1"></i> Cancel
                        </a>
                        <button type="submit" class="btn btn-amber">
                            <i class="bi bi-check-circle me-1"></i> Update Manager
                        </button>
                    </div>

                </form>
            </div>

            <!-- Info Panel -->
            <div class="info-panel">
                <i class="bi bi-info-circle-fill"></i>
                <p class="mb-0">
                    <strong>Note:</strong> Please verify the manager's details before saving. The updated information will be reflected in the manager list after a successful update.
                </p>
            </div>

        </div>

        <!-- Footer -->
        <div class="footer">© 2026 Eventora. All rights reserved.</div>

    </div>

    <script>
        function toggleSidebar() {
            document.getElementById("sidebar").classList.toggle("show");
        }

        document.addEventListener("DOMContentLoaded", function () {
            // Close mobile sidebar on outside click
            document.addEventListener("click", function (event) {
                const sidebar = document.getElementById("sidebar");
                const menuButton = document.querySelector(".menu-toggle");

                if (
                    window.innerWidth <= 991 &&
                    sidebar &&
                    sidebar.classList.contains("show") &&
                    !sidebar.contains(event.target) &&
                    menuButton &&
                    !menuButton.contains(event.target)
                ) {
                    sidebar.classList.remove("show");
                }
            });

            // Allow only digits in the mobile number field
            const mobileInput = document.getElementById("mobile");
            if (mobileInput) {
                mobileInput.addEventListener("input", function () {
                    this.value = this.value.replace(/[^0-9]/g, "").slice(0, 15);
                });
            }

            // Form validation
            const form = document.getElementById("editManagerForm");
            if (form) {
                form.addEventListener("submit", function (e) {
                    if (!this.checkValidity()) {
                        e.preventDefault();
                        this.reportValidity();
                    }
                });
            }
        });
    </script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>