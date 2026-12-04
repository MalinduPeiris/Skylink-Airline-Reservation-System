document.querySelectorAll('[data-password-toggle]').forEach(toggle => {
  const input = document.getElementById(toggle.dataset.passwordToggle);
  if (!input) return;
  toggle.addEventListener('click', () => {
    const showing = input.type === 'password';
    input.type = showing ? 'text' : 'password';
    toggle.textContent = showing ? 'Hide' : 'Show';
    toggle.setAttribute('aria-pressed', String(showing));
    toggle.setAttribute('aria-label', `${showing ? 'Hide' : 'Show'} ${input.id.replace(/([A-Z])/g, ' $1').toLowerCase()}`);
    input.focus();
  });
});

const changePasswordForm = document.getElementById('passwordResetForm');
if (changePasswordForm) {
  changePasswordForm.addEventListener('submit', event => {
    const newPassword = document.getElementById('newPassword');
    const confirmPassword = document.getElementById('confirmPassword');
    const mismatch = document.getElementById('passwordMismatch');
    const valid = newPassword.value === confirmPassword.value;
    mismatch.hidden = valid;
    confirmPassword.setCustomValidity(valid ? '' : 'New passwords do not match');
    if (!valid) {
      event.preventDefault();
      confirmPassword.focus();
      confirmPassword.reportValidity();
    }
  });
  document.getElementById('confirmPassword').addEventListener('input', event => {
    event.target.setCustomValidity('');
    document.getElementById('passwordMismatch').hidden = true;
  });
}
