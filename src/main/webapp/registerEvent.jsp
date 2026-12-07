
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Eventora | Register Event</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css"
          rel="stylesheet">

    <!-- External CSS -->
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/registerEvent.css">
</head>

<body>

    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg fixed-top">
        <div class="container">

            <a class="navbar-brand" href="index.jsp">
                <i class="bi bi-calendar-event"></i>
                Eventora
            </a>

            <button class="navbar-toggler" type="button"
                    data-bs-toggle="collapse"
                    data-bs-target="#mainNavbar"
                    aria-controls="mainNavbar"
                    aria-expanded="false"
                    aria-label="Toggle navigation">

                <span class="navbar-toggler-icon"></span>
            </button>

            <div class="collapse navbar-collapse" id="mainNavbar">

                <ul class="navbar-nav ms-auto align-items-lg-center">

                    <li class="nav-item">
                        <a class="nav-link" href="index.jsp">
                            Home
                        </a>
                    </li>

                    <li class="nav-item">
                        <a class="nav-link active" href="registerEvent.jsp">
                            Register Event
                        </a>
                    </li>

                    <li class="nav-item ms-lg-3">
                        <a class="nav-login" href="login.jsp">
                            Login
                            <i class="bi bi-arrow-right"></i>
                        </a>
                    </li>

                </ul>

            </div>
        </div>
    </nav>


    <!-- Registration Page -->
    <main class="registration-page">

        <div class="container">

            <div class="register-container">

                <!-- Page Heading -->
                <div class="register-heading">

                    <div class="heading-icon">
                        <i class="bi bi-calendar2-plus"></i>
                    </div>

                    <span class="section-label">
                        EVENT REGISTRATION
                    </span>

                    <h1>Register Your Event</h1>

                    <p>
                        Share your event details and let us help
                        you organize your special occasion.
                    </p>

                </div>


                <!-- Status Message -->
                <%
                    String status = (String) request.getAttribute("status");

                    if (status != null) {
                %>

                    <div class="alert alert-info status-message">
                        <i class="bi bi-info-circle me-2"></i>
                        <%= status %>
                    </div>

                <%
                    }
                %>


                <!-- Registration Form -->
                <form action="registerEvent" id="eventForm">

                    <div class="form-section-title">
                        <i class="bi bi-person-lines-fill"></i>
                        Client Information
                    </div>

                    <div class="row g-4">

                        <!-- Client Name -->
                        <div class="col-md-6">

                            <label class="form-label" for="clientName">
                                Client Name
                                <span class="required">*</span>
                            </label>

                            <div class="input-group custom-input">

                                <span class="input-group-text">
                                    <i class="bi bi-person"></i>
                                </span>

                                <input type="text"
                                       class="form-control"
                                       id="clientName"
                                       name="clientName"
                                       placeholder="Enter client name"
                                       maxlength="150"
                                       required>

                            </div>

                        </div>


                        <!-- Mobile Number -->
                        <div class="col-md-6">

                            <label class="form-label" for="mobileNumber">
                                Mobile Number
                                <span class="required">*</span>
                            </label>

                            <div class="input-group custom-input">

                                <span class="input-group-text">
                                    <i class="bi bi-telephone"></i>
                                </span>

                                <input type="tel"
                                       class="form-control"
                                       id="mobileNumber"
                                       name="mobileNumber"
                                       placeholder="Enter mobile number"
                                       maxlength="15"
                                       pattern="[0-9]{10,15}"
                                       title="Enter a valid mobile number (10 to 15 digits)"
                                       required>

                            </div>

                        </div>

                    </div>


                    <!-- Event Information -->
                    <div class="form-section-title event-section">
                        <i class="bi bi-calendar2-event"></i>
                        Event Information
                    </div>

                    <div class="row g-4">

                        <!-- Event Name -->
                        <div class="col-md-6">

                            <label class="form-label" for="eventName">
                                Event Name
                                <span class="required">*</span>
                            </label>

                            <div class="input-group custom-input">

                                <span class="input-group-text">
                                    <i class="bi bi-calendar-event"></i>
                                </span>

                                <input type="text"
                                       class="form-control"
                                       id="eventName"
                                       name="eventName"
                                       placeholder="Enter event name"
                                       maxlength="150"
                                       required>

                            </div>

                        </div>


                        <!-- Venue -->
                        <div class="col-md-6">

                            <label class="form-label" for="venue">
                                Venue
                                <span class="required">*</span>
                            </label>

                            <div class="input-group custom-input">

                                <span class="input-group-text">
                                    <i class="bi bi-geo-alt"></i>
                                </span>

                                <input type="text"
                                       class="form-control"
                                       id="venue"
                                       name="venue"
                                       placeholder="Enter event venue"
                                       maxlength="200"
                                       required>

                            </div>

                        </div>


                        <!-- Description -->
                        <div class="col-12">

                            <label class="form-label" for="description">
                                Event Description
                                <span class="required">*</span>
                            </label>

                            <textarea class="form-control custom-textarea"
                                      id="description"
                                      name="description"
                                      placeholder="Describe your event..."
                                      maxlength="1000"
                                      required></textarea>

                            <div class="description-info">
                                <small>
                                    Provide a short description of your event.
                                </small>

                                <small id="descriptionCount">
                                    0 / 1000
                                </small>
                            </div>

                        </div>


                        <!-- Event Date -->
                        <div class="col-md-6">

                            <label class="form-label" for="eventDate">
                                Event Date
                                <span class="required">*</span>
                            </label>

                            <div class="input-group custom-input">

                                <span class="input-group-text">
                                    <i class="bi bi-calendar-date"></i>
                                </span>

                                <input type="date"
                                       class="form-control"
                                       id="eventDate"
                                       name="eventDate"
                                       required>

                            </div>

                        </div>


                        <!-- Event Time -->
                        <div class="col-md-6">

                            <label class="form-label" for="eventTime">
                                Event Time
                                <span class="required">*</span>
                            </label>

                            <div class="input-group custom-input">

                                <span class="input-group-text">
                                    <i class="bi bi-clock"></i>
                                </span>

                                <input type="time"
                                       class="form-control"
                                       id="eventTime"
                                       name="eventTime"
                                       required>

                            </div>

                        </div>


                        <!-- Capacity -->
                        <div class="col-md-6">

                            <label class="form-label" for="capacity">
                                Event Capacity
                                <span class="required">*</span>
                            </label>

                            <div class="input-group custom-input">

                                <span class="input-group-text">
                                    <i class="bi bi-people"></i>
                                </span>

                                <input type="number"
                                       class="form-control"
                                       id="capacity"
                                       name="capacity"
                                       placeholder="Maximum attendees"
                                       min="1"
                                       required>

                            </div>

                            <small class="field-help">
                                Maximum number of attendees.
                            </small>

                        </div>

                    </div>


                    <!-- Form Actions -->
                    <div class="form-actions">

                        <a href="index.jsp" class="btn-cancel">
                            <i class="bi bi-arrow-left"></i>
                            Back to Home
                        </a>

                        <button type="reset" class="btn-reset">
                            <i class="bi bi-arrow-counterclockwise"></i>
                            Reset
                        </button>

                        <button type="submit" class="btn-save">
                            <i class="bi bi-check-circle"></i>
                            Register Event
                        </button>

                    </div>

                </form>


                <!-- Footer -->
                <div class="register-footer">
                    <i class="bi bi-shield-check"></i>
                    Eventora · Smart Event Management System
                </div>

            </div>

        </div>

    </main>


    <!-- Bootstrap JavaScript -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js">
    </script>


    <!-- Page JavaScript -->
    <script>

        // Description character counter
        const description = document.getElementById("description");
        const descriptionCount = document.getElementById("descriptionCount");

        function updateDescriptionCount() {
            descriptionCount.textContent =
                description.value.length + " / 1000";
        }

        description.addEventListener("input", updateDescriptionCount);


        // Prevent selecting past dates
        const eventDate = document.getElementById("eventDate");

        const today = new Date();

        const localToday = new Date(
            today.getTime() - today.getTimezoneOffset() * 60000
        ).toISOString().split("T")[0];

        eventDate.min = localToday;


        // Capacity validation
        document.getElementById("eventForm").addEventListener("submit",
            function(event) {

                const capacity = Number(
                    document.getElementById("capacity").value
                );

                if (capacity < 1) {
                    event.preventDefault();
                    alert("Event capacity must be at least 1.");
                }

            });


        // Reset character counter
        document.getElementById("eventForm").addEventListener("reset",
            function() {

                setTimeout(function() {
                    updateDescriptionCount();
                }, 0);

            });

    </script>

</body>
</html>
