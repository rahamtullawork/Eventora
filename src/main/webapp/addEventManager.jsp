<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Add Event Manager | Eventora</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css"
	rel="stylesheet">
<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/addEventManager.css">
</head>

<body>

	<%
	String email = (String) session.getAttribute("email");
	String role = (String) session.getAttribute("role");

	if (email == null || !"admin".equals(role)) {
		response.sendRedirect("login.jsp");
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
				<button class="menu-toggle" type="button" onclick="toggleSidebar()"
					aria-label="Toggle navigation">
					<i class="bi bi-list"></i>
				</button>
				<h6>Add Event Manager</h6>
			</div>

			<div class="profile">
				<div class="profile-info text-end d-none d-sm-block">
					<div class="profile-role">Administrator</div>
					<small class="profile-email"><%=email%></small>
				</div>
				<div class="profile-icon">
					<i class="bi bi-person-fill"></i>
				</div>
			</div>
		</div>

		<!-- Page Content -->
		<div class="page-content">

			<div class="breadcrumb-custom">
				<a href="admin.jsp">Dashboard</a>
				<span class="mx-2">/</span>
				<a href="findAllManagers">Manage Managers</a>
				<span class="mx-2">/</span>
				<span class="active">Add Manager</span>
			</div>

			<div class="page-heading">
				<div>
					<h3>Add Event Manager</h3>
					<p>Create a new event manager account.</p>
				</div>
			</div>

			<!-- Form Card -->
			<div class="form-card">
				<div class="form-card-header">
					<div class="form-icon">
						<i class="bi bi-person-plus"></i>
					</div>
					<div>
						<h5>Manager Information</h5>
						<p>Enter the manager's personal and account details.</p>
					</div>
				</div>

				<form action="addEventManager" method="post" id="addManagerForm">

					<div class="row">
						<div class="col-md-6 mb-3">
							<label class="form-label" for="name">
								Full Name <span class="text-amber">*</span>
							</label>
							<div class="input-group">
								<span class="input-group-text">
									<i class="bi bi-person"></i>
								</span>
								<input type="text" class="form-control" id="name" name="name"
									maxlength="100" placeholder="Enter manager name" required>
							</div>
						</div>

						<div class="col-md-6 mb-3">
							<label class="form-label" for="email">
								Email Address <span class="text-amber">*</span>
							</label>
							<div class="input-group">
								<span class="input-group-text">
									<i class="bi bi-envelope"></i>
								</span>
								<input type="email" class="form-control" id="email" name="email"
									placeholder="Enter email address" required>
							</div>
							<small class="form-text">This email address will be used for manager login.</small>
						</div>
					</div>

					<div class="row">
						<div class="col-md-6 mb-3">
							<label class="form-label" for="mobile">
								Mobile Number <span class="text-amber">*</span>
							</label>
							<div class="input-group">
								<span class="input-group-text">
									<i class="bi bi-telephone"></i>
								</span>
								<input type="tel" class="form-control" name="mobile" id="mobile"
									placeholder="Enter mobile number" pattern="[0-9]{10,15}"
									maxlength="15" inputmode="numeric" required>
							</div>
							<small class="form-text">Enter a mobile number containing 10 to 15 digits.</small>
						</div>

						<div class="col-md-6 mb-3">
							<label class="form-label" for="password">
								Password <span class="text-amber">*</span>
							</label>
							<div class="input-group">
								<span class="input-group-text">
									<i class="bi bi-lock"></i>
								</span>
								<input type="password" class="form-control password-input"
									name="password" id="password" placeholder="Enter password"
									minlength="8" required>
								<button type="button" class="password-toggle"
									onclick="togglePassword()" aria-label="Show password">
									<i class="bi bi-eye" id="passwordIcon"></i>
								</button>
							</div>
							<small class="form-text">Password must contain at least 8 characters.</small>
						</div>
					</div>

					<div class="form-actions">
						<a href="findAllManagers" class="btn btn-outline-secondary">
							<i class="bi bi-arrow-left me-1"></i> Cancel
						</a>
						<button type="submit" class="btn btn-amber">
							<i class="bi bi-person-plus me-1"></i> Add Manager
						</button>
					</div>

				</form>
			</div>

			<!-- Info Panel -->
			<div class="info-panel">
				<i class="bi bi-info-circle-fill"></i>
				<p class="mb-0">
					<strong>Note:</strong> Ensure the email address is unique. The manager can use the registered email and password to log in to Eventora.
				</p>
			</div>

		</div>

		<div class="footer">© 2026 Eventora. All rights reserved.</div>

	</div>

	<script src="${pageContext.request.contextPath}/js/addEventManager.js"></script>
	<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>