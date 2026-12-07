<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<%
String email = (String) session.getAttribute("email");
String role = (String) session.getAttribute("role");

if (email == null || !"admin".equals(role)) {
	response.sendRedirect("login.jsp");
	return;
}
%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Assign Event | EventHub</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css"
	rel="stylesheet">
<link rel="stylesheet" href="css/assignEvent.css">

</head>

<body>

	<aside class="sidebar" id="sidebar">

		<div class="brand">

			<div class="brand-icon">
				<i class="bi bi-calendar-event"></i>
			</div>

			<div>
				<h5>EventHub</h5>
				<small>Management Portal</small>
			</div>

		</div>

		<p class="menu-label">Main Menu</p>

		<a href="admin.jsp" class="sidebar-link"> <i
			class="bi bi-grid-1x2"></i> Dashboard
		</a> <a href="findAllEvents" class="sidebar-link active"> <i
			class="bi bi-calendar-check"></i> Manage Events
		</a> <a href="findAllManagers" class="sidebar-link"> <i
			class="bi bi-people"></i> Event Managers
		</a>

		<div class="mt-4">

			<p class="menu-label">Account</p>

			<a href="logout" class="sidebar-link logout"> <i
				class="bi bi-box-arrow-right"></i> Logout
			</a>

		</div>

	</aside>

	<!-- Main Content -->

	<div class="main-content">

		<!-- Topbar -->

		<div class="topbar">

			<div class="d-flex align-items-center gap-3">

				<button class="btn btn-light mobile-menu-btn" type="button"
					onclick="toggleSidebar()">

					<i class="bi bi-list fs-4"></i>

				</button>

				<div>
					<h5>Assign Event</h5>
					<small class="text-muted">Allocate events to managers</small>
				</div>

			</div>

			<div class="admin-profile">

				<div class="text-end admin-email">

					<div class="fw-semibold">Administrator</div>

					<small class="text-muted"><%=email%></small>

				</div>

				<div class="admin-avatar">
					<i class="bi bi-person-fill"></i>
				</div>

			</div>

		</div>

		<!-- Page Content -->

		<main class="page-content">

			<div class="breadcrumb-text">
				Dashboard / Events / <strong class="text-dark">Assign Event</strong>
			</div>

			<!-- Heading -->

			<div class="page-heading">

				<h3>Assign Event to Manager</h3>

				<p>Select an event and an event manager to create an assignment.
				</p>

			</div>

			<!-- Assignment Panel -->

			<div class="assignment-panel">

				<div class="panel-heading">

					<div class="panel-icon">
						<i class="bi bi-person-check"></i>
					</div>

					<div>
						<h5>Assignment Details</h5>
						<p>Choose the manager and event below.</p>
					</div>

				</div>

				<form action="assignEvent" id="assignForm">

					<div class="row g-4">

						<div class="col-md-6">

							<label class="form-label" for="managerId"> Select Event
								Manager <span class="text-danger">*</span>
							</label>

							<div class="input-group">

								<span class="input-group-text"> <i class="bi bi-person"></i>
								</span> <select name="managerEmail" id="managerId" class="form-select"
									required>

									<option value="">Choose a manager</option>

									<c:forEach items="${managers}" var="manager">

										<option value="${manager.email}"
											${param.managerEmail == manager.email ? 'selected' : ''}>

											<c:out value="${manager.name}" /> -
											<c:out value="${manager.email}" />

										</option>

									</c:forEach>

								</select>

							</div>

							<small class="field-help"> Select the manager responsible
								for this event. </small>

						</div>

						<!-- Event Selection -->

						<div class="col-md-6">

							<label class="form-label" for="eventId"> Select Event <span
								class="text-danger">*</span>
							</label>

							<div class="input-group">

								<span class="input-group-text"> <i
									class="bi bi-calendar-event"></i>
								</span> <select name="eventId" id="eventId" class="form-select"
									required>

									<option value="">Choose an event</option>

									<c:forEach items="${events}" var="event">

										<option value="${event.eventId}">

											<c:out value="${event.eventName}" />

										</option>

									</c:forEach>

								</select>

							</div>

							<small class="field-help"> Select the event you want to
								assign. </small>

						</div>

						<!-- Assignment Preview -->

						<div class="col-12">

							<div class="preview-panel">

								<h6>
									<i class="bi bi-eye me-2 text-primary"></i> Assignment Preview
								</h6>

								<div class="row g-3">

									<div class="col-md-6">

										<div class="preview-item">

											<i class="bi bi-person-badge"></i>

											<div>
												<small>Selected Manager</small> <strong id="managerPreview">
													Not selected </strong>
											</div>

										</div>

									</div>

									<div class="col-md-6">

										<div class="preview-item">

											<i class="bi bi-calendar-check"></i>

											<div>
												<small>Selected Event</small> <strong id="eventPreview">
													Not selected </strong>
											</div>

										</div>

									</div>

								</div>

							</div>

						</div>

					</div>

					<!-- Information -->

					<div class="assignment-info d-flex align-items-start gap-3">

						<i class="bi bi-info-circle"></i>

						<p>Please verify the selected manager and event before
							submitting. The assignment will be processed when you click the
							Assign Event button.</p>

					</div>

					<!-- Buttons -->

					<div class="form-actions">

						<a href="findAllEvents" class="btn-cancel"> <i
							class="bi bi-arrow-left me-1"></i> Back to Events
						</a>

						<button type="reset" class="btn btn-light border">
							<i class="bi bi-arrow-counterclockwise me-1"></i> Reset
						</button>

						<button type="submit" class="btn btn-assign">
							<i class="bi bi-check-circle me-1"></i> Assign Event
						</button>

					</div>

				</form>

			</div>

		</main>

		<!-- Footer -->

		<footer class="footer"> © 2026 EventHub | Event Management
			System </footer>

	</div>

	<!-- Bootstrap JS -->

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

	<script>
		// Mobile Sidebar

		function toggleSidebar() {
			document.getElementById("sidebar").classList.toggle("show");
		}

		// Close sidebar when clicking outside on mobile

		document.addEventListener("click", function(event) {

			const sidebar = document.getElementById("sidebar");
			const menuButton = document.querySelector(".mobile-menu-btn");

			if (window.innerWidth <= 991 && sidebar.classList.contains("show")
					&& !sidebar.contains(event.target)
					&& !menuButton.contains(event.target)) {

				sidebar.classList.remove("show");

			}

		});

		// Assignment Preview

		const managerSelect = document.getElementById("managerId");
		const eventSelect = document.getElementById("eventId");

		const managerPreview = document.getElementById("managerPreview");
		const eventPreview = document.getElementById("eventPreview");

		function updatePreview() {

			const selectedManager = managerSelect.options[managerSelect.selectedIndex];

			const selectedEvent = eventSelect.options[eventSelect.selectedIndex];

			managerPreview.textContent = managerSelect.value ? selectedManager.text
					.trim()
					: "Not selected";

			eventPreview.textContent = eventSelect.value ? selectedEvent.text
					.trim() : "Not selected";

		}

		managerSelect.addEventListener("change", updatePreview);
		eventSelect.addEventListener("change", updatePreview);

		// Display preselected manager, if available

		updatePreview();

		// Reset Preview

		document.getElementById("assignForm").addEventListener("reset",
				function() {

					setTimeout(updatePreview, 0);

				});

		// Form Validation

		document
				.getElementById("assignForm")
				.addEventListener(
						"submit",
						function(event) {

							if (!managerSelect.value || !eventSelect.value) {

								event.preventDefault();

								alert("Please select both an event manager and an event.");

							}

						});
	</script>

</body>
</html>