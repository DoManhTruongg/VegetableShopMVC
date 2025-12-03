// 👉 Simple JS: Toggle show/hide password and confirm password

document.addEventListener('DOMContentLoaded', () => {
    const passwordInput = document.getElementById('password');
    const passwordToggle = document.getElementById('passwordToggle');
    const confirmPasswordInput = document.getElementById('confirmPassword');
    const confirmPasswordToggle = document.getElementById('confirmPasswordToggle');

    function setupToggle(input, toggle) {
        if (!input || !toggle) return;

        toggle.addEventListener('click', () => {
            const eyeIcon = toggle.querySelector('.eye-icon');
            const isPassword = input.getAttribute('type') === 'password';

            input.setAttribute('type', isPassword ? 'text' : 'password');

            // Optional: toggle icon style if you use an icon class
            if (eyeIcon) {
                eyeIcon.classList.toggle('show-password', isPassword);
            }
        });
    }

    setupToggle(passwordInput, passwordToggle);
    setupToggle(confirmPasswordInput, confirmPasswordToggle);
});