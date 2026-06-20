<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Online FIR Portal | Login</title>
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <%
    response.setHeader("Cache-Control","no-cache, no-store, must-revalidate");
    response.setHeader("Pragma","no-cache");
    response.setDateHeader("Expires", 0);
%>

  <style>
    :root {
      --primary: #1d4ed8;       /* blue */
      --primary-dark: #1e40af;
      --accent: #f97316;        /* orange */
      --bg1: #020617;
      --bg2: #0f172a;
      --text-main: #0f172a;
      --text-muted: #6b7280;
      --surface: #f9fafb;
      --border-soft: #e5e7eb;
      --error-color: #dc2626;
      --success-color: #16a34a;
      --radius-lg: 16px;
      --radius-md: 10px;
      --shadow: 0 18px 45px rgba(15, 23, 42, 0.45);
      --transition: 0.25s ease;
    }

    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    }

    body {
      min-height: 100vh;
      padding: 24px;
      display: flex;
      align-items: center;
      justify-content: center;
      background:
        radial-gradient(circle at top, rgba(37, 99, 235, 0.5), transparent 55%),
        linear-gradient(135deg, var(--bg1), var(--bg2));
      color: var(--text-main);
      position: relative;
      overflow: hidden;
    }

    .login-wrapper {
      width: 100%;
      max-width: 440px;
      animation: dropInFromTop 0.55s cubic-bezier(0.19, 1, 0.22, 1) forwards;
      transform-origin: top center;
    }

    @keyframes dropInFromTop {
      0% {
        opacity: 0;
        transform: translateY(-120%) scale(0.95);
      }
      100% {
        opacity: 1;
        transform: translateY(0) scale(1);
      }
    }

    .login-card {
      background: var(--surface);
      border-radius: var(--radius-lg);
      box-shadow: var(--shadow);
      border: 1px solid rgba(15, 23, 42, 0.08);
      overflow: hidden;
    }

    .login-top-bar {
      height: 5px;
      background: linear-gradient(90deg, var(--primary-dark), var(--accent));
    }

    .login-header {
      padding: 18px 22px 10px;
      border-bottom: 1px solid var(--border-soft);
      background: linear-gradient(135deg, rgba(226, 232, 240, 0.85), #ffffff);
    }

    .portal-name {
      font-size: 0.75rem;
      letter-spacing: 0.16em;
      text-transform: uppercase;
      color: var(--primary-dark);
      font-weight: 700;
      margin-bottom: 6px;
      display: flex;
      align-items: center;
      gap: 6px;
    }

    .portal-name::before {
      content: "";
      width: 6px;
      height: 6px;
      border-radius: 999px;
      background: var(--accent);
    }

    .login-header h1 {
      font-size: 1.5rem;
      font-weight: 650;
      margin-bottom: 3px;
      color: var(--primary-dark);
    }

    .login-header p {
      font-size: 0.9rem;
      color: var(--text-muted);
    }

    .login-body {
      padding: 18px 22px 20px;
    }

    .form-group {
      margin-bottom: 16px;
    }

    .form-group label {
      display: block;
      margin-bottom: 6px;
      font-weight: 500;
      font-size: 0.9rem;
      color: #111827;
    }

    .form-control {
      width: 100%;
      padding: 10px 12px;
      border-radius: var(--radius-md);
      border: 1px solid #d1d5db;
      background: #ffffff;
      color: var(--text-main);
      font-size: 0.95rem;
      transition: var(--transition);
    }

    .form-control::placeholder {
      color: #9ca3af;
    }

    .form-control:focus {
      outline: none;
      border-color: var(--primary);
      box-shadow: 0 0 0 2px rgba(59, 130, 246, 0.25);
    }

    .password-container {
      position: relative;
    }

    .toggle-password {
      position: absolute;
      right: 10px;
      top: 50%;
      transform: translateY(-50%);
      background: none;
      border: none;
      cursor: pointer;
      padding: 4px;
      display: flex;
      align-items: center;
      justify-content: center;
    }

    .toggle-password svg {
      width: 20px;
      height: 20px;
      fill: #9ca3af;
      transition: var(--transition);
    }

    .toggle-password:hover svg {
      fill: var(--primary);
    }

    .forgot-password {
      text-align: right;
      margin-top: 4px;
      margin-bottom: 14px;
    }

    .forgot-password a {
      font-size: 0.85rem;
      color: var(--primary-dark);
      text-decoration: none;
      font-weight: 500;
    }

    .forgot-password a:hover {
      text-decoration: underline;
    }

    .btn {
      display: block;
      width: 100%;
      padding: 10px 12px;
      border-radius: var(--radius-md);
      border: none;
      font-size: 0.96rem;
      font-weight: 600;
      cursor: pointer;
      transition: var(--transition);
    }

    .btn-primary {
      background: linear-gradient(135deg, var(--primary), var(--primary-dark));
      color: #ffffff;
      box-shadow: 0 8px 20px rgba(37, 99, 235, 0.4);
    }

    .btn-primary:hover {
      background: linear-gradient(135deg, var(--primary-dark), var(--primary));
      transform: translateY(-1px);
    }

    .btn-primary:active {
      transform: translateY(0);
      box-shadow: 0 4px 12px rgba(30, 64, 175, 0.5);
    }

    .alert {
      padding: 8px 10px;
      border-radius: var(--radius-md);
      margin-bottom: 12px;
      font-size: 0.84rem;
    }

    .alert-success {
      background-color: rgba(22, 163, 74, 0.08);
      color: var(--success-color);
      border: 1px solid rgba(22, 163, 74, 0.4);
    }

    .alert-error {
      background-color: rgba(220, 38, 38, 0.08);
      color: var(--error-color);
      border: 1px solid rgba(220, 38, 38, 0.4);
    }

    .login-footer {
      margin-top: 14px;
      text-align: center;
      font-size: 0.9rem;
      color: var(--text-muted);
    }

    .login-footer a {
      color: var(--primary-dark);
      text-decoration: none;
      font-weight: 600;
    }

    .login-footer a:hover {
      text-decoration: underline;
    }

    /* Bottom Google section (centered) */
    .bottom-social {
      margin-top: 18px;
      border-top: 1px dashed var(--border-soft);
      padding-top: 14px;
      text-align: center;
    }

    .or-divider {
      display: flex;
      align-items: center;
      gap: 8px;
      margin-bottom: 10px;
      color: var(--text-muted);
      font-size: 0.85rem;
      justify-content: center;
    }

    .or-divider span {
      white-space: nowrap;
    }

    .or-divider::before,
    .or-divider::after {
      content: "";
      width: 26%;
      height: 1px;
      background: var(--border-soft);
    }

    .btn-google {
      background: #ffffff;
      color: #111827;
      border-radius: var(--radius-md);
      border: 1px solid #d1d5db;
      display: inline-flex;            /* important for centering */
      align-items: center;
      justify-content: center;
      gap: 8px;
      padding: 9px 10px;
      font-size: 0.95rem;
      font-weight: 600;
      cursor: pointer;
      transition: var(--transition);
    }

    .btn-google img {
      width: 20px;
      height: 20px;
      display: block;
    }

    .btn-google:hover {
      background: #f3f4f6;
      transform: translateY(-1px);
      box-shadow: 0 6px 18px rgba(15, 23, 42, 0.18);
    }

    .btn-google:active {
      transform: translateY(0);
      box-shadow: 0 2px 8px rgba(15, 23, 42, 0.25);
    }

    /* Location overlay */
    .location-overlay {
      position: fixed;
      inset: 0;
      background: rgba(15, 23, 42, 0.9);
      display: flex;
      align-items: center;
      justify-content: center;
      z-index: 9999;
    }

    .location-box {
      background: #020617;
      border-radius: 14px;
      border: 1px solid rgba(148, 163, 184, 0.7);
      padding: 18px 20px;
      max-width: 360px;
      width: 90%;
      text-align: left;
      color: #e5e7eb;
      box-shadow: 0 20px 55px rgba(0, 0, 0, 0.85);
    }

    .location-box-header {
      display: flex;
      align-items: center;
      gap: 10px;
      margin-bottom: 8px;
    }

    .location-box-icon {
      width: 34px;
      height: 34px;
      border-radius: 999px;
      background: linear-gradient(135deg, var(--primary), var(--accent));
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 18px;
    }

    .location-box h2 {
      font-size: 1.1rem;
      margin: 0;
    }

    .location-box p {
      font-size: 0.9rem;
      color: #cbd5f5;
      margin-top: 4px;
    }

    .location-btn {
      margin-top: 12px;
      padding: 8px 12px;
      border-radius: var(--radius-md);
      border: none;
      background: linear-gradient(135deg, var(--primary), var(--primary-dark));
      color: #ffffff;
      font-weight: 600;
      font-size: 0.9rem;
      cursor: pointer;
      width: 100%;
      transition: var(--transition);
    }

    .location-btn:hover {
      background: linear-gradient(135deg, var(--primary-dark), var(--primary));
    }

    .location-error {
      margin-top: 8px;
      font-size: 0.8rem;
      color: var(--accent);
    }

    @media (max-width: 480px) {
      body {
        padding: 14px;
      }
      .login-body {
        padding: 16px 16px 18px;
      }
      .login-header {
        padding: 16px;
      }
    }
  </style>
</head>
<body>
  <!-- Location overlay: blocks the page until location is allowed -->
  <div class="location-overlay" id="locationOverlay">
    <div class="location-box">
      <div class="location-box-header">
        <div class="location-box-icon">📍</div>
        <h2>Location required</h2>
      </div>
      <p>
        To use the Online FIR Portal, we need access to your approximate location.
        This helps attach the correct area / police station to your FIR.
      </p>
      <p style="margin-top:4px;">
        Please enable location in your device and browser, then click the button below.
      </p>
      <button type="button" class="location-btn" id="allowLocationBtn">
        Allow location access
      </button>
      <div class="location-error" id="locationError"></div>
    </div>
  </div>

  <!-- Actual login UI (blocked by overlay until location is granted) -->
  <div class="login-wrapper">
    <div class="login-card">
      <div class="login-top-bar"></div>

      <div class="login-header">
        <div class="portal-name">Online FIR Portal</div>
        <h1>Sign in</h1>
        <p>Access and track your FIRs and complaints securely.</p>
      </div>

      <div class="login-body">
        <% if ("1".equals(request.getParameter("registered"))) { %>
          <div class="alert alert-success">
            Registration successful. Please login with your credentials.
          </div>
        <% } %>

        <% if ("1".equals(request.getParameter("error"))) { %>
          <div class="alert alert-error">
            Invalid username or password. Please try again.
          </div>
        <% } %>

        <!-- Email / username login -->
        <form method="post" action="login" id="loginForm">
          <div class="form-group">
            <label for="identifier">Email or Username</label>
            <input
              type="text"
              id="identifier"
              name="identifier"
              class="form-control"
              placeholder="Enter your registered email or username"
              required
            >
          </div>

          <div class="form-group">
            <label for="password">Password</label>
            <div class="password-container">
              <input
                type="password"
                id="password"
                name="password"
                class="form-control"
                placeholder="Enter your password"
                required
              >
              <button type="button" class="toggle-password" id="togglePassword">
                <!-- Eye icon -->
                <svg class="eye-icon" viewBox="0 0 24 24">
                  <path d="M12 9a3 3 0 0 0-3 3a3 3 0 0 0 3 3a3 3 0 0 0 3-3a3 3 0 0 0-3-3m0 8a5 5 0 0 1-5-5a5 5 0 0 1 5-5a5 5 0 0 1 5 5a5 5 0 0 1-5 5m0-12.5C7 4.5 2.73 7.61 1 12c1.73 4.39 6 7.5 11 7.5s9.27-3.11 11-7.5c-1.73-4.39-6-7.5-11-7.5z"/>
                </svg>
                <!-- Eye slash icon -->
                <svg class="eye-slash-icon" viewBox="0 0 24 24" style="display:none;">
                  <path d="M11.83 9L15 12.16V12a3 3 0 0 0-3-3h-.17m-4.3.8l1.55 1.55c-.05.21-.08.42-.08.65a3 3 0 0 0 3 3c.22 0 .44-.03.65-.08l1.55 1.55c-.67.33-1.41.53-2.2.53a5 5 0 0 1-5-5c0-.79.2-1.53.53-2.2M2 4.27l2.28 2.28l.45.45C3.08 8.3 1.78 10 1 12c1.73 4.39 6 7.5 11 7.5c1.55 0 3.03-.3 4.38-.84l.43.42L19.73 22 21 20.73 3.27 3M12 7a5 5 0 0 1 5 5c0 .64-.13 1.26-.36 1.82l2.93 2.93c1.5-1.25 2.7-2.89 3.43-4.75c-1.73-4.39-6-7.5-11-7.5c-1.4 0-2.74.25-4 .7l2.17 2.15C10.74 7.13 11.35 7 12 7z"/>
                </svg>
              </button>
            </div>
            <div class="forgot-password">
              <a href="forgot-password.jsp">Forgot password?</a>
            </div>
          </div>

          <button type="submit" class="btn btn-primary">Sign In</button>
        </form>

        <div class="login-footer">
          <p>New to the portal? <a href="registration.jsp">Create a citizen account</a></p>
        </div>

        <!-- Bottom: Continue with Google (centered) -->
        
      </div>
    </div>
  </div>

  <script>
    // Toggle password visibility
    document.getElementById('togglePassword').addEventListener('click', function () {
      const passwordInput = document.getElementById('password');
      const eyeIcon = this.querySelector('.eye-icon');
      const eyeSlashIcon = this.querySelector('.eye-slash-icon');

      if (passwordInput.type === 'password') {
        passwordInput.type = 'text';
        eyeIcon.style.display = 'none';
        eyeSlashIcon.style.display = 'block';
      } else {
        passwordInput.type = 'password';
        eyeIcon.style.display = 'block';
        eyeSlashIcon.style.display = 'none';
      }
    });

    // Basic form validation
    document.getElementById('loginForm').addEventListener('submit', function (e) {
      const identifier = document.getElementById('identifier').value.trim();
      const password = document.getElementById('password').value;

      if (!identifier || !password) {
        e.preventDefault();
        alert('Please fill in both username/email and password.');
      }
    });

    // Location overlay logic: page is blocked until location is allowed
    const overlay = document.getElementById('locationOverlay');
    const allowLocationBtn = document.getElementById('allowLocationBtn');
    const locationError = document.getElementById('locationError');

    function showError(msg) {
      locationError.textContent = msg;
      console.log('Geolocation error:', msg);
    }

    function handlePermissionState(state) {
      console.log('Geolocation permission state:', state);
      if (state === 'granted') {
        overlay.style.display = 'none'; // allow login
      } else if (state === 'denied') {
        showError(
          'You have blocked location for this site. Open browser site settings, set Location to "Allow", then reload this page.'
        );
      } else if (state === 'prompt') {
        requestLocation();
      }
    }

    function requestLocation() {
      locationError.textContent = '';

      if (!navigator.geolocation) {
        showError('Geolocation is not supported by this browser. Login cannot continue on this device.');
        return;
      }

      if (!window.isSecureContext) {
        showError('Location works only on HTTPS or http://localhost. Please run the portal on a secure origin.');
        return;
      }

      navigator.geolocation.getCurrentPosition(
        function (position) {
          console.log('Location granted:', position.coords);
          overlay.style.display = 'none'; // success, hide overlay
        },
        function (err) {
          console.log('getCurrentPosition error:', err);
          if (err.code === 1) {
            showError(
              'Permission denied. Please allow location in the browser popup or in site settings, then click again.'
            );
          } else if (err.code === 2) {
            showError('Location unavailable. Check that GPS/location is turned ON, then try again.');
          } else if (err.code === 3) {
            showError('Location request timed out. Ensure location is ON and try again.');
          } else {
            showError('Unable to get your location. Please enable location and try again.');
          }
        },
        {
          enableHighAccuracy: false,
          timeout: 15000,
          maximumAge: 0
        }
      );
    }

    function initLocationGate() {
      if (!navigator.geolocation) {
        showError('Geolocation is not supported by this browser. Login cannot continue on this device.');
        return;
      }

      if (!window.isSecureContext) {
        showError('Location works only on HTTPS or http://localhost. Please run the portal on a secure origin.');
        return;
      }

      if (navigator.permissions && navigator.permissions.query) {
        navigator.permissions
          .query({ name: 'geolocation' })
          .then(function (permissionStatus) {
            handlePermissionState(permissionStatus.state);
            permissionStatus.onchange = function () {
              handlePermissionState(this.state);
            };
          })
          .catch(function () {
            // Fallback: just request directly
            requestLocation();
          });
      } else {
        requestLocation();
      }
    }

    // Initialize location gate when page loads
    document.addEventListener('DOMContentLoaded', initLocationGate);

    // Retry button inside overlay
    allowLocationBtn.addEventListener('click', requestLocation);
  </script>
</body>
</html>