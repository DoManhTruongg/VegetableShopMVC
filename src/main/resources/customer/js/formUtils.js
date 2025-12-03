// Shared Form Utilities
// This file contains common functionality used across all login forms

class FormUtils {
	static setupPasswordToggle(passwordInput, toggleButton) {
	    if (toggleButton && passwordInput) {
	        toggleButton.addEventListener('click', () => {
	            const isPassword = passwordInput.type === 'password';
	            const eyeIcon = toggleButton.querySelector('.eye-icon');
	            
	            passwordInput.type = isPassword ? 'text' : 'password';
	            if (eyeIcon) {
	                eyeIcon.classList.toggle('show-password', isPassword);
	            }
	            
	            // Add smooth transition effect
	            toggleButton.style.transform = 'scale(0.9)';
	            setTimeout(() => {
	                toggleButton.style.transform = 'scale(1)';
	            }, 150);
	            
	            // Keep focus on password input
	            passwordInput.focus();
	        });
	    }
	}
}