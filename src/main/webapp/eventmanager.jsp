<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%
String email = (String) session.getAttribute("email");
String role = (String) session.getAttribute("role");

if (email == null || !"manager".equals(role)) {
	response.sendRedirect("login.jsp");
	return;
}
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Event Manager Dashboard | Eventora</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css"
	rel="stylesheet">
<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/eventManager.css">
</head>

<body>

	<!-- Sidebar -->
	<aside class="sidebar" id="sidebar">
		<div class="brand">
			<div class="brand-icon">
				<i class="bi bi-calendar-event"></i>
			</div>
			<div>
				<h5>Eventora</h5>
				<small>Management Portal</small>
			</div>
		</div>

		<p class="menu-label">Main Menu</p>

		<a href="eventmanager.jsp" class="sidebar-link active">
			<i class="bi bi-grid-1x2"></i> Dashboard
		</a>
		<a href="findMyEvents" class="sidebar-link">
			<i class="bi bi-calendar-check"></i> My Events
		</a>
		<a href="addEvent.jsp" class="sidebar-link">
			<i class="bi bi-plus-circle"></i> Add Event
		</a>

		<div class="mt-4">
			<p class="menu-label">Account</p>
			<a href="logout" class="sidebar-link logout">
				<i class="bi bi-box-arrow-right"></i> Logout
			</a>
		</div>
	</aside>

	<!-- Main Content -->
	<div class="main-content">

		<!-- Topbar -->
		<header class="topbar">
			<div class="d-flex align-items-center gap-3">
				<button class="mobile-menu-btn" type="button"
					onclick="toggleSidebar()" aria-label="Toggle navigation">
					<i class="bi bi-list fs-4"></i>
				</button>
				<div>
					<h5>Manager Dashboard</h5>
					<small class="topbar-subtitle">Your event management workspace</small>
				</div>
			</div>

			<div class="manager-profile">
				<div class="text-end manager-email d-none d-sm-block">
					<div class="fw-semibold">Event Manager</div>
					<small><%=email%></small>
				</div>
				<div class="manager-avatar">
					<i class="bi bi-person-fill"></i>
				</div>
			</div>
		</header>

		<!-- Page Content -->
		<main class="page-content">

			<div class="breadcrumb-text">
				<span>Dashboard</span>
				<span class="mx-2">/</span>
				<strong class="breadcrumb-active">Overview</strong>
			</div>

			<!-- Welcome Banner -->
			<section class="welcome-banner">
				<div class="welcome-content">
					<span class="welcome-badge">EVENT MANAGER WORKSPACE</span>
					<h2>Welcome to Eventora!</h2>
					<p>
						Hello, <strong><%=email%></strong>. Manage your events, organize
						activities, and keep everything running smoothly from one place.
					</p>
					<a href="addEvent.jsp" class="welcome-btn">
						<i class="bi bi-plus-circle"></i> Create New Event
					</a>
				</div>
				<i class="bi bi-calendar2-event welcome-icon" aria-hidden="true"></i>
			</section>

			<!-- Section Heading -->
			<div class="section-heading">
				<div>
					<h4>Quick Actions</h4>
					<p>Choose what you would like to do today.</p>
				</div>
			</div>

			<!-- Dashboard Cards -->
			<div class="row g-4">

				<!-- Add Event Card -->
				<div class="col-lg-6 col-md-6">
					<div class="dashboard-card">
						<div class="card-icon">
							<i class="bi bi-calendar-plus"></i>
						</div>
						<h5>Add New Event</h5>
						<p>Create and organize a new event by providing its name,
							description, date, time, venue, and capacity.</p>
						<a href="addEvent.jsp" class="card-link">
							Create Event <i class="bi bi-arrow-right"></i>
						</a>
					</div>
				</div>

				<!-- Manage Events Card -->
				<div class="col-lg-6 col-md-6">
					<div class="dashboard-card">
						<div class="card-icon">
							<i class="bi bi-calendar-check"></i>
						</div>
						<h5>Manage My Events</h5>
						<p>View all your events and manage their information. You can
							edit event details or delete events when required.</p>
						<a href="findMyEvents" class="card-link">
							View My Events <i class="bi bi-arrow-right"></i>
						</a>
					</div>
				</div>

			</div>

			<!-- Information Panel -->
			<div class="info-panel">
				<h5>
					<i class="bi bi-info-circle-fill me-2"></i> Quick Information
				</h5>

				<div class="info-item">
					<i class="bi bi-person-check"></i>
					<span>You are logged in as an Event Manager.</span>
				</div>

				<div class="info-item">
					<i class="bi bi-calendar-plus"></i>
					<span>Use <strong>Add New Event</strong> to create an event.</span>
				</div>

				<div class="info-item">
					<i class="bi bi-pencil-square"></i>
					<span>Use <strong>Manage My Events</strong> to edit or delete your events.</span>
				</div>
			</div>

		</main>

		<!-- Footer -->
		<footer class="footer">© 2026 Eventora | Smart Event Management System</footer>

	</div>

	<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
	<script src="${pageContext.request.contextPath}/js/eventManager.js"></script>

</body>
</html>