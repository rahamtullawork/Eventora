function toggleSidebar() {
    document.getElementById("sidebar").classList.toggle("show");
}

document.addEventListener("DOMContentLoaded", function () {
    const description = document.getElementById("description");
    const charCount = document.getElementById("charCount");

    if (description && charCount) {
        function updateCharCount() {
            charCount.textContent = description.value.length;
        }

        updateCharCount();
        description.addEventListener("input", updateCharCount);
    }
});