<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%
    String email = (String) session.getAttribute("email");
    String role = (String) session.getAttribute("role");
    String status = (String) session.getAttribute("status");
    String message = (String) session.getAttribute("message");
    session.removeAttribute("status");
    session.removeAttribute("message");

    if (email == null || !("manager".equalsIgnoreCase(role) || "admin".equalsIgnoreCase(role))) {
        response.sendRedirect("login.jsp");
        return;
    }
    boolean isAdmin = "admin".equalsIgnoreCase(role);
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><%= isAdmin ? "All Events" : "My Events" %> | Eventora</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/viewEvents.css">
</head>
<body>
<aside class="sidebar" id="sidebar">
    <a class="brand" href="<%= isAdmin ? "admin.jsp" : "eventmanager.jsp" %>">
        <span class="brand-icon"><i class="bi bi-calendar-event"></i></span>
        <span><strong>Eventora</strong><small>Management Portal</small></span>
    </a>
    <p class="menu-label">MAIN MENU</p>
    <% if (isAdmin) { %>
        <a href="admin.jsp" class="sidebar-link"><i class="bi bi-grid-1x2"></i> Dashboard</a>
        <a href="findAllEvents" class="sidebar-link active"><i class="bi bi-calendar-check"></i> Manage Events</a>
        <a href="findAllManagers" class="sidebar-link"><i class="bi bi-people"></i> Event Managers</a>
    <% } else { %>
        <a href="eventmanager.jsp" class="sidebar-link"><i class="bi bi-grid-1x2"></i> Dashboard</a>
        <a href="findMyEvents" class="sidebar-link active"><i class="bi bi-calendar-check"></i> My Events</a>
        <a href="addEvent.jsp" class="sidebar-link"><i class="bi bi-plus-circle"></i> Add Event</a>
    <% } %>
    <div class="sidebar-account">
        <p class="menu-label">ACCOUNT</p>
        <a href="logout" class="sidebar-link logout"><i class="bi bi-box-arrow-right"></i> Logout</a>
    </div>
    <div class="sidebar-footer"><span class="status-dot"></span> Portal access active</div>
</aside>

<div class="main-content">
    <header class="topbar">
        <div class="topbar-left">
            <button class="mobile-menu-btn" type="button" onclick="toggleSidebar()" aria-label="Toggle navigation"><i class="bi bi-list"></i></button>
            <div><h1><%= isAdmin ? "Manage Events" : "My Events" %></h1><small>Event management workspace</small></div>
        </div>
        <div class="profile">
            <div class="profile-details"><strong><%= isAdmin ? "Administrator" : "Event Manager" %></strong><small><c:out value="${sessionScope.email}" /></small></div>
            <span class="profile-avatar"><i class="bi bi-person-fill"></i></span>
        </div>
    </header>

    <main class="page-content">
        <div class="breadcrumb-line"><span>Dashboard</span><i class="bi bi-chevron-right"></i><span>Events</span><i class="bi bi-chevron-right"></i><strong><%= isAdmin ? "All Events" : "My Events" %></strong></div>
        <section class="page-heading">
            <div><span class="eyebrow">EVENT WORKSPACE</span><h2><%= isAdmin ? "All Events" : "My Events" %></h2>
                <p><%= isAdmin ? "View and manage all events in the system." : "View and manage the events associated with your account." %></p>
            </div>
            <a href="addEvent.jsp" class="primary-button"><i class="bi bi-plus-lg"></i> Add Event</a>
        </section>

        <section class="events-panel">
            <div class="panel-heading">
                <div><h3>Event Details</h3><p>Browse and manage event information.</p></div>
                <label class="search-box" for="eventSearch"><i class="bi bi-search"></i><input type="search" id="eventSearch" placeholder="Search events..."></label>
            </div>
            <div class="table-responsive">
                <table class="table events-table" id="eventsTable">
                    <thead><tr>
                        <th>Event ID</th><th>Client Name</th><th>Mobile Number</th><th>Event Name</th><th>Description</th><th>Date</th><th>Time</th><th>Venue</th><th>Capacity</th>
                        <% if (isAdmin) { %><th>Manager Email</th><% } %><th>Actions</th>
                    </tr></thead>
                    <tbody>
                    <c:forEach items="${eventList}" var="e">
                        <tr>
                            <td><span class="event-id">#${e.eventId}</span></td>
                            <td><span class="client-name"><c:out value="${e.clientName}" /></span></td>
                            <td><c:out value="${e.mobileNumber}" /></td>
                            <td><span class="event-name"><c:out value="${e.eventName}" /></span></td>
                            <td class="description-cell"><c:out value="${e.description}" /></td>
                            <td><c:out value="${e.eventDate}" /></td>
                            <td><c:out value="${e.eventTime}" /></td>
                            <td><c:out value="${e.venue}" /></td>
                            <td><span class="capacity-pill"><c:out value="${e.capacity}" /></span></td>
                            <% if (isAdmin) { %><td><c:out value="${e.managerEmail}" /></td><% } %>
                            <td><div class="action-group">
                                <a href="loadEvent?id=${e.eventId}" class="action-btn edit-btn" title="Edit Event" aria-label="Edit Event"><i class="bi bi-pencil-square"></i></a>
                                <% if (isAdmin) { %><a href="loadAssignEvent?id=${e.eventId}" class="action-btn assign-btn" title="Assign Event" aria-label="Assign Event"><i class="bi bi-person-plus"></i></a><% } %>
                                <a href="delete?id=${e.eventId}" class="action-btn delete-btn" title="Delete Event" aria-label="Delete Event" onclick="return confirm('Are you sure you want to delete this event?')"><i class="bi bi-trash3"></i></a>
                            </div></td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>
                <div class="empty-state d-none" id="emptyState"><i class="bi bi-calendar-x"></i><h4>No matching events found</h4><p>Try changing your search keyword.</p></div>
            </div>
        </section>
    </main>
    <footer class="footer"><span>© 2026 Eventora</span><span>Smart Event Management System</span></footer>
</div>

<div class="modal fade status-modal" id="eventStatusModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered"><div class="modal-content"><div class="modal-body text-center p-4">
        <% if ("success".equals(status)) { %><div class="modal-status-icon success"><i class="bi bi-check-circle-fill"></i></div><h4>Success!</h4>
        <% } else if ("error".equals(status)) { %><div class="modal-status-icon error"><i class="bi bi-x-circle-fill"></i></div><h4>Action Failed</h4><% } %>
        <p><%= message != null ? message : "" %></p>
        <button type="button" class="primary-button modal-ok" data-bs-dismiss="modal">OK</button>
    </div></div></div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
    function toggleSidebar() {
        document.getElementById("sidebar").classList.toggle("show");
    }

    document.addEventListener("click", function(event) {
        const sidebar = document.getElementById("sidebar");
        const menuButton = document.querySelector(".mobile-menu-btn");
        if (window.innerWidth <= 991 && sidebar.classList.contains("show") &&
            !sidebar.contains(event.target) && !menuButton.contains(event.target)) {
            sidebar.classList.remove("show");
        }
    });

    const searchInput = document.getElementById("eventSearch");
    const tableRows = document.querySelectorAll("#eventsTable tbody tr");
    const emptyState = document.getElementById("emptyState");

    if (searchInput) {
        searchInput.addEventListener("input", function() {
            const searchValue = this.value.toLowerCase().trim();
            let visibleCount = 0;
            tableRows.forEach(function(row) {
                const matches = row.innerText.toLowerCase().includes(searchValue);
                row.style.display = matches ? "" : "none";
                if (matches) visibleCount++;
            });
            emptyState.classList.toggle("d-none", visibleCount !== 0);
        });
    }

    document.addEventListener("DOMContentLoaded", function() {
        const statusValue = "<%= status != null ? status : "" %>";
        if (statusValue === "success" || statusValue === "error") {
            const modalElement = document.getElementById("eventStatusModal");
            new bootstrap.Modal(modalElement).show();
        }
    });
</script>
</body>
</html>