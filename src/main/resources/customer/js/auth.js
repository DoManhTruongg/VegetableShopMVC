document.addEventListener("DOMContentLoaded", function () {
  const togglePassword = document.querySelector("#togglePassword");
  const password = document.querySelector("#password");

  if (togglePassword && password) {
    togglePassword.addEventListener("click", function () {
      const isHidden = password.getAttribute("type") === "password";
      password.setAttribute("type", isHidden ? "text" : "password");
      this.classList.remove(isHidden ? "fa-regular" : "fa-regular", isHidden ? "fa-eye" : "fa-eye-slash");
      this.classList.add(isHidden ? "fa-regular" : "fa-regular", isHidden ? "fa-eye-slash" : "fa-eye");
    });document.addEventListener("DOMContentLoaded", function () {
    // Danh sách các ô mật khẩu và icon con mắt tương ứng
    const toggles = [
        { btn: "#togglePassword", input: "#password" },
        { btn: "#toggleConfirmPassword", input: "#confirmPassword" },
    ];

    toggles.forEach(({ btn, input }) => {
        const toggleBtn = document.querySelector(btn);
        const inputField = document.querySelector(input);

        if (toggleBtn && inputField) {
            toggleBtn.addEventListener("click", function () {
                const isHidden = inputField.getAttribute("type") === "password";
                inputField.setAttribute("type", isHidden ? "text" : "password");

                // Toggle icon FontAwesome
                this.classList.toggle("fa-eye");
                this.classList.toggle("fa-eye-slash");
            });
        }
    });

    console.log("✅ JS xác thực (auth.js) đã hoạt động!");
});
  }
});