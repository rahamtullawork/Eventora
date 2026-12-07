<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.mvc.model.Event"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Edit Event | Eventora</title>

<link
    href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
    rel="stylesheet">
<link
    href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css"
    rel="stylesheet">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/editEvent.css">
</head>

<body>

    <%
    String email = (String) session.getAttribute("email");
    String role = (String) session.getAttribute("role");

    if (email == null || (!"admin".equals(role) && !"manager".equals(role))) {
        response.sendRedirect("login.jsp");
        return;
    }

    Event event = (Event) request.getAttribute("event");

    if (event == null || event.getEventId() == 0) {
        response.sendRedirect("admin".equals(role) ? "findAllEvents" : "findMyEvents");
        return;
    }
    %>

    <!-- Sidebar -->
    <div class="sidebar" id="sidebar">
        <div class="brand">
            <i class="bi bi-calendar-event-fill"></i> Eventora
        </div>

        <div class="menu-label">Main Menu</div>

        <%
        if ("admin".equals(role)) {
        %>
        <a href="admin.jsp">
            <i class="bi bi-grid"></i> Dashboard
        </a> 
        <a href="findAllEvents" class="active">
            <i class="bi bi-calendar3"></i> Manage Events
        </a> 
        <a href="findAllManagers">
            <i class="bi bi-people"></i> Manage Managers
        </a>
        <%
        } else {
        %>
        <a href="eventmanager.jsp">
            <i class="bi bi-grid"></i> Dashboard
        </a> 
        <a href="findMyEvents" class="active">
            <i class="bi bi-calendar3"></i> My Events
        </a> 
        <a href="addEvent.jsp">
            <i class="bi bi-plus-circle"></i> Add Event
        </a>
        <%
        }
        %>

        <div class="menu-label mt-4">Account</div>
        <a href="logout">
            <i class="bi bi-box-arrow-right"></i> Logout
        </a>
    </div>

    <!-- Main Content -->
    <div class="main-content">

        <!-- Topbar -->
        <div class="topbar">
            <div class="topbar-left">
                <button class="menu-toggle" onclick="toggleSidebar()" aria-label="Toggle navigation">
                    <i class="bi bi-list"></i>
                </button>
                <h6>Edit Event</h6>
            </div>

            <div class="profile">
                <div class="profile-icon">
                    <i class="bi bi-person-fill"></i>
                </div>
                <span><%= "admin".equals(role) ? "Administrator" : "Event Manager" %></span>
            </div>
        </div>

        <!-- Page Content -->
        <div class="page-content">

            <!-- Breadcrumb -->
            <div class="breadcrumb-custom">
                <a href="<%= "admin".equals(role) ? "admin.jsp" : "eventmanager.jsp" %>">Dashboard</a> 
                <span class="mx-2 text-muted">/</span> 
                <a href="<%= "admin".equals(role) ? "findAllEvents" : "findMyEvents" %>">
                    <%= "admin".equals(role) ? "Manage Events" : "My Events" %>
                </a> 
                <span class="mx-2 text-muted">/</span> 
                <span class="active">Edit Event</span>
            </div>

            <div class="page-heading">
                <div>
                    <h3>Edit Event</h3>
                    <p>Update the event details and save your changes.</p>
                </div>
            </div>

            <!-- Edit Form Card -->
            <div class="form-card">
                <div class="form-card-header">
                    <div class="form-icon">
                        <i class="bi bi-pencil-square"></i>
                    </div>
                    <div>
                        <h5>Event Information</h5>
                        <p>Modify the information for this event.</p>
                    </div>
                </div>

                <form action="updateEvent" method="post" id="editEventForm">
                    <input type="hidden" name="eventId" value="<%= event.getEventId() %>">

                    <div class="mb-3">
                        <label class="form-label">Client Name <span class="text-amber">*</span></label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="bi bi-person"></i></span> 
                            <input type="text" class="form-control" name="clientName"
                                value="<%= event.getClientName() %>" maxlength="150" required>
                        </div>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Mobile Number <span class="text-amber">*</span></label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="bi bi-telephone"></i></span> 
                            <input type="tel" class="form-control" name="mobileNumber"
                                value="<%= event.getMobileNumber() %>" maxlength="15"
                                pattern="[0-9]{10,15}" required>
                        </div>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Event Name <span class="text-amber">*</span></label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="bi bi-calendar-event"></i></span> 
                            <input type="text" class="form-control" name="eventName"
                                value="<%= event.getEventName() %>" maxlength="150" required>
                        </div>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Description <span class="text-amber">*</span></label>
                        <textarea class="form-control" name="description" id="description"
                            maxlength="1000" rows="4" required><%= event.getDescription() %></textarea>
                        <div class="d-flex justify-content-end mt-1">
                            <small class="text-muted"><span id="charCount">0</span>/1000 characters</small>
                        </div>
                    </div>

                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label class="form-label">Event Date <span class="text-amber">*</span></label>
                            <div class="input-group">
                                <span class="input-group-text"><i class="bi bi-calendar3"></i></span> 
                                <input type="date" class="form-control" name="eventDate"
                                    id="eventDate" value="<%= event.getEventDate() %>" required>
                            </div>
                        </div>

                        <div class="col-md-6 mb-3">
                            <label class="form-label">Event Time <span class="text-amber">*</span></label>
                            <div class="input-group">
                                <span class="input-group-text"><i class="bi bi-clock"></i></span> 
                                <input type="text" class="form-control" name="eventTime"
                                    value="<%= event.getEventTime() %>" placeholder="10:00 AM" required>
                            </div>
                        </div>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Venue <span class="text-amber">*</span></label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="bi bi-geo-alt"></i></span> 
                            <input type="text" class="form-control" name="venue"
                                value="<%= event.getVenue() %>" maxlength="200" required>
                        </div>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Capacity <span class="text-amber">*</span></label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="bi bi-people"></i></span> 
                            <input type="number" class="form-control" name="capacity"
                                value="<%= event.getCapacity() %>" min="1" required>
                        </div>
                        <small class="form-text text-muted">Enter the maximum number of attendees.</small>
                    </div>

                    <%
                    if ("admin".equals(role)) {
                    %>
                    <div class="mb-3">
                        <label class="form-label">Manager Email <span class="text-amber">*</span></label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="bi bi-envelope"></i></span> 
                            <input type="email" class="form-control" name="managerEmail"
                                value="<%= event.getManagerEmail() %>" required>
                        </div>
                        <small class="form-text text-muted">The event will be assigned to this manager.</small>
                    </div>
                    <%
                    }
                    %>

                    <div class="form-actions">
                        <a href="<%= "admin".equals(role) ? "findAllEvents" : "findMyEvents" %>"
                           class="btn btn-outline-secondary"> 
                            <i class="bi bi-arrow-left me-1"></i> Cancel
                        </a>
                        <button type="submit" class="btn btn-amber">
                            <i class="bi bi-check-circle me-1"></i> Update Event
                        </button>
                    </div>

                </form>
            </div>

            <!-- Info Panel -->
            <div class="info-panel">
                <i class="bi bi-info-circle-fill"></i>
                <p class="mb-0">
                    <strong>Note:</strong> Please verify the event details before updating. Changes will be reflected in the event management system after a successful update.
                </p>
            </div>

        </div>

        <!-- Footer -->
        <div class="footer">© 2026 Eventora. All rights reserved.</div>

    </div>

    <script src="${pageContext.request.contextPath}/js/editEvent.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>