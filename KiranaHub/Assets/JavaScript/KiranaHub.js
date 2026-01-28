// This is for view password
function togglePassword(inputId, iconId) {
    var input = document.getElementById(inputId);
    var icon = document.getElementById(iconId);
    if (input.type === "password") {
        input.type = "text";
        icon.classList.remove("fa-eye-slash");
        icon.classList.add("fa-eye");
    } else {
        input.type = "password";
        icon.classList.remove("fa-eye");
        icon.classList.add("fa-eye-slash");
    }
}

// This is for dropdown in header
document.addEventListener("DOMContentLoaded", function () {
    const userProfileContainer = document.querySelector(".user-profile-container");
    const userDropdown = document.getElementById("userDropdownMenu");

    if (userProfileContainer) {
        userProfileContainer.addEventListener("click", function (event) {
            event.stopPropagation();
            this.classList.toggle("active");
        });

        // Close dropdown when clicking outside
        document.addEventListener("click", function (event) {
            if (!userProfileContainer.contains(event.target)) {
                userProfileContainer.classList.remove("active");
            }
        });
    }
});


//This is for navbar
document.addEventListener("DOMContentLoaded", function () {
    const navLinks = document.querySelectorAll(".nav-menu a");

    navLinks.forEach(link => {
        link.addEventListener("click", function () {
            // Remove 'active' class from all links
            navLinks.forEach(nav => nav.classList.remove("active"));

            // Add 'active' class to the clicked link
            this.classList.add("active");
        });
    });
});


// This is for logout
function logoutUser() {
    window.location.href = '/Pages/User/Logout.aspx';
}
//This is for add to cart
function showNotification(message) {
    var notificationDiv = document.getElementById('notificationDiv');
    notificationDiv.innerHTML = message;
    notificationDiv.style.display = 'block';

    // Hide notification after 3 seconds
    setTimeout(function () {
        notificationDiv.style.display = 'none';
    }, 3000);
}
//Optional JavaScript for basic carousel functionality
document.addEventListener('DOMContentLoaded', function () {
    const dots = document.querySelectorAll('.nav-dot');
    const carousel = document.querySelector('.testimonial-carousel');
    const items = document.querySelectorAll('.testimonial-item');

    dots.forEach((dot, index) => {
        dot.addEventListener('click', () => {
            // Update active dot
            document.querySelector('.nav-dot.active').classList.remove('active');
            dot.classList.add('active');

            // Calculate scroll position
            const itemWidth = items[0].offsetWidth + 30; // Width + gap
            carousel.scrollTo({
                left: itemWidth * index,
                behavior: 'smooth'
            });
        });
    });
});

function closeModal(modalId) {
    document.getElementById(modalId).style.display = 'none';
}



