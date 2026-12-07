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

String status = (String) session.getAttribute("status");
String message = (String) session.getAttribute("message");

// Clear message after retrieving it
session.removeAttribute("status");
session.removeAttribute("message");
%>

<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Event Managers | Eventora</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css"
	rel="stylesheet">

<link rel="stylesheet" href="${pageContext.request.contextPath}/css/viewManagers.css">

</head>

<body>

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

		<a href="admin.jsp" class="sidebar-link"> <i
			class="bi bi-grid-1x2"></i> Dashboard
		</a> <a href="findAllEvents" class="sidebar-link"> <i
			class="bi bi-calendar-check"></i> Manage Events
		</a> <a href="findAllManagers" class="sidebar-link active"> <i
			class="bi bi-people"></i> Event Managers
		</a>

		<div class="mt-4">

			<p class="menu-label">Account</p>

			<a href="logout" class="sidebar-link logout"> <i
				class="bi bi-box-arrow-right"></i> Logout
			</a>

		</div>

	</aside>

	<div class="main-content">

		<div class="topbar">

			<div class="d-flex align-items-center gap-3">

				<button class="btn btn-light mobile-menu-btn" type="button"
					onclick="toggleSidebar()">

					<i class="bi bi-list fs-4"></i>

				</button>

				<div>
					<h5>Event Managers</h5>
					<small class="text-muted">Manage your event management team</small>
				</div>

			</div>

			<div class="admin-profile">

				<div class="text-end admin-email d-none d-sm-block">

					<div class="fw-semibold">Administrator</div>

					<small class="text-muted"><%=email%></small>

				</div>

				<div class="admin-avatar">
					<i class="bi bi-person-fill"></i>
				</div>

			</div>

		</div>

		<main class="page-content">

			<div class="breadcrumb-text">
				Dashboard / Managers / <strong class="text-dark">Event
					Managers</strong>
			</div>

			<div class="page-heading">

				<h3>Event Managers</h3>

				<p>View, manage, and assign events to your registered event
					managers.</p>

			</div>

			<div class="managers-panel">

				<div class="panel-heading">

					<div>
						<h5>Manager Details</h5>
						<p>Browse and manage registered event managers.</p>
					</div>

					<div class="d-flex gap-2 flex-wrap">

						<div class="search-box">

							<i class="bi bi-search"></i> <input type="text"
								id="managerSearch" class="form-control"
								placeholder="Search managers...">

						</div>

						<a href="addEventManager.jsp" class="add-manager-btn"> <i
							class="bi bi-person-plus"></i> Add Manager

						</a>

					</div>

				</div>

				<c:choose>

					<c:when test="${empty managerList}">

						<div class="empty-state">

							<i class="bi bi-people"></i>

							<h5>No event managers found</h5>

							<p class="mb-3">Start by adding your first event manager.</p>

							<a href="addEventManager.jsp" class="add-manager-btn"> <i
								class="bi bi-plus-lg"></i> Add Event Manager

							</a>

						</div>

					</c:when>

					<c:otherwise>

						<div class="table-responsive">

							<table class="table managers-table" id="managersTable">

								<thead>

									<tr>

										<th>Manager ID</th>
										<th>Name</th>
										<th>Email</th>
										<th>Mobile</th>
										<th>Actions</th>

									</tr>

								</thead>

								<tbody>

									<c:forEach items="${managerList}" var="manager">

										<tr>

											<td><span class="manager-id"> #${manager.id} </span></td>

											<td><span class="manager-avatar"> <i
													class="bi bi-person-fill"></i>
											</span> <span class="manager-name"> <c:out
														value="${manager.name}" />
											</span></td>

											<td><c:out value="${manager.email}" /></td>

											<td><c:out value="${manager.mobile}" /></td>

											<td>

												<div class="d-flex align-items-center flex-wrap">

													<a href="getManager?id=${manager.id}"
														class="action-btn edit-btn" title="Edit Manager"> <i
														class="bi bi-pencil-square"></i> Edit

													</a>

													<a href="loadAssignEvent?id=${manager.id}"
														class="action-btn assign-btn" title="Assign Event"> <i
														class="bi bi-calendar-plus"></i> Assign

													</a>

													<a href="deleteManager?id=${manager.id}"
														class="action-btn delete-btn" title="Delete Manager"
														onclick="return confirm('Delete this manager?')"> <i
														class="bi bi-trash3"></i> Delete

													</a>

												</div>

											</td>

										</tr>

									</c:forEach>

								</tbody>

							</table>

							<div class="empty-state d-none" id="emptyState">

								<i class="bi bi-search"></i>

								<h5>No matching managers found</h5>

								<p class="mb-0">Try changing your search keyword.</p>

							</div>

						</div>

					</c:otherwise>

				</c:choose>

			</div>

		</main>

		<footer class="footer"> © 2026 Eventora | Smart Event Management System </footer>

	</div>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

	<script>
    function toggleSidebar() {
        document.getElementById("sidebar").classList.toggle("show");
    }

    // Close sidebar when clicking outside on mobile
    document.addEventListener("click", function(event) {
        const sidebar = document.getElementById("sidebar");
        const menuButton = document.querySelector(".mobile-menu-btn");

        if (window.innerWidth <= 991 &&
            sidebar.classList.contains("show") &&
            !sidebar.contains(event.target) &&
            !menuButton.contains(event.target)) {
            sidebar.classList.remove("show");
        }
    });

    // Manager Search
    const searchInput = document.getElementById("managerSearch");
    const tableRows = document.querySelectorAll("#managersTable tbody tr");
    const emptyState = document.getElementById("emptyState");

    if (searchInput) {
        searchInput.addEventListener("keyup", function() {
            const searchValue = this.value.toLowerCase().trim();
            let visibleCount = 0;

            tableRows.forEach(function(row) {
                const rowText = row.innerText.toLowerCase();
                if (rowText.includes(searchValue)) {
                    row.style.display = "";
                    visibleCount++;
                } else {
                    row.style.display = "none";
                }
            });

            if (visibleCount === 0) {
                emptyState.classList.remove("d-none");
            } else {
                emptyState.classList.add("d-none");
            }
        });
    }

	document.addEventListener("DOMContentLoaded", function() {
	    const status = "<%= status != null ? status : "" %>";

	    if (status === "success" || status === "error") {
	        const modalElement = document.getElementById("assignmentStatusModal");
	        const modal = new bootstrap.Modal(modalElement);
	        modal.show();
	    }
	});
	</script>

	<!-- Status Modal -->
	<div class="modal fade" id="assignmentStatusModal" tabindex="-1"
		aria-hidden="true">

		<div class="modal-dialog modal-dialog-centered">

			<div class="modal-content">

				<div class="modal-body text-center p-4">

					<%
					if ("success".equals(status)) {
					%>

					<div class="text-success mb-3">
						<i class="bi bi-check-circle-fill" style="font-size: 65px;"></i>
					</div>

					<h4 class="text-success">Success!</h4>

					<%
					} else if ("error".equals(status)) {
					%>

					<div class="text-danger mb-3">
						<i class="bi bi-x-circle-fill" style="font-size: 65px;"></i>
					</div>

					<h4 class="text-danger">Action Failed!</h4>

					<%
					}
					%>

					<p class="text-muted">
						<%=message != null ? message : ""%>
					</p>

					<button type="button" class="btn btn-primary px-4"
						data-bs-dismiss="modal">OK</button>

				</div>

			</div>

		</div>

	</div>

</body>
</html>i