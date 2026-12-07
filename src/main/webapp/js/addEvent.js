// Responsive navigation drawer
const sidebar = document.getElementById("sidebar");
const overlay = document.getElementById("sidebarOverlay");
const menuToggle = document.getElementById("menuToggle");

function closeSidebar() {
    sidebar.classList.remove("open");
    overlay.classList.remove("show");
}

// Open and close sidebar using the menu button
menuToggle.addEventListener("click", () => {
    sidebar.classList.toggle("open");
    overlay.classList.toggle("show");
});

// Close sidebar when clicking outside it
overlay.addEventListener("click", closeSidebar);


// Prevent choosing a date in the past
const eventDate = document.getElementById("eventDate");

const now = new Date();

const localToday = new Date(
    now.getTime() - now.getTimezoneOffset() * 60000
).toISOString().slice(0, 10);

eventDate.min = localToday;


// Live event description character counter
const description = document.getElementById("description");
const descriptionCount = document.getElementById("descriptionCount");

function updateDescriptionCount() {
    descriptionCount.textContent =
        `${description.value.length} / 1000`;
}

description.addEventListener("input", updateDescriptionCount);

// Initialize the counter when the page loads
updateDescriptionCount();


// Form validation
const eventForm = document.getElementById("eventForm");

eventForm.addEventListener("submit", (event) => {

    const eventName = document
        .getElementById("eventName")
        .value
        .trim();

    const venue = document
        .getElementById("venue")
        .value
        .trim();

    const descriptionValue = description.value.trim();

    const capacity = Number(
        document.getElementById("capacity").value
    );

    const mobile = document
        .getElementById("mobileNumber")
        .value
        .trim();


    // Validate required text fields
    if (
        !eventName ||
        !venue ||
        !descriptionValue
    ) {
        event.preventDefault();

        alert("Please fill in all required fields.");
        return;
    }


    // Validate mobile number: 10 to 15 digits
    if (!/^[0-9]{10,15}$/.test(mobile)) {
        event.preventDefault();

        alert("Please enter a valid mobile number.");
        return;
    }


    // Validate event capacity
    if (
        !Number.isInteger(capacity) ||
        capacity < 1
    ) {
        event.preventDefault();

        alert("Event capacity must be at least 1.");
        return;
    }

});