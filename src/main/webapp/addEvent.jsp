<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<% String email=(String) session.getAttribute("email"); String role=(String) session.getAttribute("role"); if
    (email==null || !("manager".equalsIgnoreCase(role) || "admin" .equalsIgnoreCase(role))) {
    response.sendRedirect("login.jsp"); return; } String status=(String) request.getAttribute("status"); boolean
    isAdmin="admin" .equalsIgnoreCase(role); %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Add Event | Eventora</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css"
            rel="stylesheet">
        <link rel="stylesheet" href="css/addEvent.css">
    </head>

    <body>
        <div class="app-shell">
            <aside class="sidebar" id="sidebar">
                <a class="brand" href="<%= isAdmin ? " admin.jsp" : "eventmanager.jsp" %>">
                    <span class="brand-icon"><i class="bi bi-calendar-event"></i></span>
                    <span class="brand-copy"><strong>Eventora</strong><small>Smart Event Management</small></span>
                </a>

                <div class="nav-caption">MAIN MENU</div>
                <% if (isAdmin) { %>
                    <a href="admin.jsp" class="sidebar-link"><i
                            class="bi bi-grid-1x2"></i><span>Dashboard</span></a>
                    <a href="findAllEvents" class="sidebar-link"><i class="bi bi-calendar-check"></i><span>All
                            Events</span></a>
                    <a href="findAllManagers" class="sidebar-link"><i class="bi bi-people"></i><span>Event
                            Managers</span></a>
                    <% } else { %>
                        <a href="eventmanager.jsp" class="sidebar-link"><i
                                class="bi bi-grid-1x2"></i><span>Dashboard</span></a>
                        <a href="findAllEvents" class="sidebar-link"><i class="bi bi-calendar-check"></i><span>My
                                Events</span></a>
                        <% } %>
                            <a href="addEvent.jsp" class="sidebar-link active"><i
                                    class="bi bi-plus-circle"></i><span>Add Event</span></a>

                            <div class="nav-caption account-caption">ACCOUNT</div>
                            <a href="logout" class="sidebar-link logout-link"><i
                                    class="bi bi-box-arrow-right"></i><span>Logout</span></a>
                            <div class="sidebar-bottom"><span class="online-dot"></span> Workspace active</div>
            </aside>

            <div class="sidebar-overlay" id="sidebarOverlay"></div>
            <section class="main-content">
                <header class="topbar">
                    <div class="topbar-left">
                        <button class="menu-toggle" type="button" id="menuToggle" aria-label="Open navigation"><i
                                class="bi bi-list"></i></button>
                        <div>
                            <div class="topbar-title">Create Event</div>
                            <div class="topbar-subtitle">Plan and organize your next event</div>
                        </div>
                    </div>
                    <div class="profile">
                        <div class="profile-info"><strong>
                                <%= isAdmin ? "Administrator" : "Event Manager" %>
                            </strong><span>
                                <%= email %>
                            </span></div>
                        <div class="profile-avatar"><i class="bi bi-person-fill"></i></div>
                    </div>
                </header>

                <main class="page-content">
                    <div class="breadcrumb"><span>Workspace</span><i
                            class="bi bi-chevron-right"></i><span>Events</span><i
                            class="bi bi-chevron-right"></i><strong>Add Event</strong></div>

                    <div class="page-intro">
                        <div>
                            <span class="eyebrow">EVENT WORKSPACE</span>
                            <h1>Create a new event</h1>
                            <p>Enter the event details to add it to your event list.</p>
                        </div>
                        <div class="intro-mark"><i class="bi bi-calendar2-plus"></i></div>
                    </div>

                    <% if (status !=null && !status.trim().isEmpty()) { %>
                        <div class="status-alert" role="alert"><i class="bi bi-info-circle-fill"></i><span>
                                <%= status %>
                            </span></div>
                        <% } %>

                            <div class="content-grid">
                                <section class="form-card">
                                    <div class="card-heading">
                                        <div class="heading-icon"><i class="bi bi-calendar-event"></i></div>
                                        <div>
                                            <h2>Event information</h2>
                                            <p>Fields marked with <span class="required">*</span> are required.</p>
                                        </div>
                                    </div>

                                    <form action="saveEvent" method="post" id="eventForm">
                                        <div class="form-grid">
                                            <div class="field">
                                                <label for="clientName">Client name <span
                                                        class="required">*</span></label>
                                                <div class="input-wrap"><i class="bi bi-person"></i><input
                                                        type="text" id="clientName" name="clientName"
                                                        placeholder="Enter client name" maxlength="150" required>
                                                </div>
                                            </div>
                                            <div class="field">
                                                <label for="mobileNumber">Mobile number <span
                                                        class="required">*</span></label>
                                                <div class="input-wrap"><i class="bi bi-telephone"></i><input
                                                        type="tel" id="mobileNumber" name="mobileNumber"
                                                        placeholder="10–15 digit number" maxlength="15"
                                                        pattern="[0-9]{10,15}"
                                                        title="Enter a valid mobile number (10 to 15 digits)"
                                                        required></div>
                                            </div>
                                            <div class="field">
                                                <label for="eventName">Event name <span
                                                        class="required">*</span></label>
                                                <div class="input-wrap"><i class="bi bi-calendar2-event"></i><input
                                                        type="text" id="eventName" name="eventName"
                                                        placeholder="e.g. Annual celebration" maxlength="150"
                                                        required></div>
                                            </div>
                                            <div class="field">
                                                <label for="venue">Venue <span class="required">*</span></label>
                                                <div class="input-wrap"><i class="bi bi-geo-alt"></i><input
                                                        type="text" id="venue" name="venue"
                                                        placeholder="Enter event venue" maxlength="200" required>
                                                </div>
                                            </div>
                                            <div class="field field-full">
                                                <label for="description">Event description <span
                                                        class="required">*</span></label>
                                                <textarea id="description" name="description"
                                                    placeholder="Describe the event, its purpose, or any important details..."
                                                    maxlength="1000" required></textarea>
                                                <div class="textarea-meta"><span>Keep the description clear and
                                                        informative.</span><span id="descriptionCount">0 /
                                                        1000</span></div>
                                            </div>
                                            <div class="field">
                                                <label for="eventDate">Event date <span
                                                        class="required">*</span></label>
                                                <div class="input-wrap"><i class="bi bi-calendar-date"></i><input
                                                        type="date" id="eventDate" name="eventDate" required></div>
                                            </div>
                                            <div class="field">
                                                <label for="eventTime">Event time <span
                                                        class="required">*</span></label>
                                                <div class="input-wrap"><i class="bi bi-clock"></i><input
                                                        type="time" id="eventTime" name="eventTime" required></div>
                                            </div>
                                            <div class="field">
                                                <label for="capacity">Event capacity <span
                                                        class="required">*</span></label>
                                                <div class="input-wrap"><i class="bi bi-people"></i><input
                                                        type="number" id="capacity" name="capacity"
                                                        placeholder="Maximum attendees" min="1" required></div>
                                                <small class="field-note">Maximum number of attendees.</small>
                                            </div>
                                        </div>

                                        <div class="form-footer">
                                            <a href="<%= isAdmin ? " admin.jsp" : "eventmanager.jsp" %>"
                                                class="btn-cancel"><i class="bi bi-arrow-left"></i> Cancel</a>
                                            <div class="form-footer-actions">
                                                <button type="reset" class="btn-reset"><i
                                                        class="bi bi-arrow-counterclockwise"></i> Reset</button>
                                                <button type="submit" class="btn-submit"><i
                                                        class="bi bi-check2-circle"></i> Save event</button>
                                            </div>
                                        </div>
                                    </form>
                                </section>

                                <aside class="tips-card">
                                    <div class="tips-title"><span><i class="bi bi-lightbulb"></i></span>
                                        <h3>Helpful tips</h3>
                                    </div>
                                    <p>Before saving your event, make sure these details are accurate.</p>
                                    <ul>
                                        <li><i class="bi bi-check-circle"></i><span>Choose a clear and meaningful
                                                event name.</span></li>
                                        <li><i class="bi bi-check-circle"></i><span>Confirm the date, time, and
                                                venue with the client.</span></li>
                                        <li><i class="bi bi-check-circle"></i><span>Enter a valid contact number for
                                                follow-up.</span></li>
                                        <li><i class="bi bi-check-circle"></i><span>Set the attendee capacity to at
                                                least one.</span></li>
                                    </ul>
                                    <div class="tip-note"><i class="bi bi-shield-check"></i><span>Review the
                                            information before submitting.</span></div>
                                </aside>
                            </div>
                            <footer class="page-footer">© 2026 Eventora <span>Smart Event Management System</span>
                            </footer>
                </main>
            </section>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
        <script src="js/addEvent.js"></script>
    </body>

    </html>