// app/javascript/validations/estudiante_email.js
document.addEventListener("DOMContentLoaded", () => {
  const form = document.getElementById("form-estudiante");
  if (!form) return;

  const emailInput = document.getElementById("estudiante_email");
  const error = document.getElementById("email_error");
  const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;

  form.addEventListener("submit", (e) => {
    if (!emailRegex.test(emailInput.value)) {
      e.preventDefault();
      error.style.display = "block";
      emailInput.focus();
    } else {
      error.style.display = "none";
    }
  });
});
