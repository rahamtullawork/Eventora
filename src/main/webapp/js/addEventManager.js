function toggleSidebar() {
    document.getElementById("sidebar").classList.toggle("show");
}

function togglePassword() {
    const password = document.getElementById("password");
    const icon = document.getElementById("passwordIcon");
    const button = icon.closest("button");

    if (password.type === "password") {
        password.type = "text";
        icon.classList.replace("bi-eye", "bi-eye-slash");
        button.setAttribute("aria-label", "Hide password");
    } else {
        password.type = "password";
        icon.classList.replace("bi-eye-slash", "bi-eye");
        button.setAttribute("aria-label", "Show password");
    }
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

    // Restrict mobile number input to digits only
    const mobileInput = document.getElementById("mobile");
    if (mobileInput) {
        mobileInput.addEventListener("input", function () {
            this.value = this.value.replace(/[^0-9]/g, "").slice(0, 15);
        });
    }

    // Form validation
    const form = document.getElementById("addManagerForm");
    if (form) {
        form.addEventListener("submit", function (e) {
            if (!this.checkValidity()) {
                e.preventDefault();
                this.reportValidity();
            }
        });
    }
});