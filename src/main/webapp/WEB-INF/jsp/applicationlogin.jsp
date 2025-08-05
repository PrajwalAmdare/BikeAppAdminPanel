<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Login and OTP Verification</title>
  <style>
    @import url('https://fonts.googleapis.com/css2?family=Inter&display=swap');

    body {
      font-family: 'Inter', sans-serif;
      background: #f5f7fa;
      display: flex;
      justify-content: center;
      align-items: center;
      height: 100vh;
      margin: 0;
    }
    .container {
      background: white;
      padding: 40px 30px;
      border-radius: 12px;
      box-shadow: 0 8px 20px rgba(0, 0, 0, 0.1);
      width: 100%;
      max-width: 400px;
      box-sizing: border-box;
      transition: all 0.3s ease;
    }
    h2 {
      text-align: center;
      margin-bottom: 24px;
      color: #222;
    }
    .form-group {
      margin-bottom: 20px;
    }
    label {
      display: block;
      font-weight: 600;
      margin-bottom: 8px;
      color: #555;
    }
    input[type="text"],
    input[type="password"],
    input[type="number"],
    input[type="tel"] {
      width: 100%;
      padding: 12px 14px;
      font-size: 16px;
      border: 2px solid #ddd;
      border-radius: 8px;
      transition: border-color 0.3s ease;
      box-sizing: border-box;
    }
    input[type="text"]:focus,
    input[type="password"]:focus,
    input[type="number"]:focus,
    input[type="tel"]:focus {
      outline: none;
      border-color: #007bff;
      box-shadow: 0 0 8px rgba(0, 123, 255, 0.3);
    }
    button {
      width: 100%;
      padding: 14px;
      background-color: #007bff;
      border: none;
      border-radius: 8px;
      color: white;
      font-size: 18px;
      font-weight: 600;
      cursor: pointer;
      transition: background-color 0.3s ease;
    }
    button:hover {
      background-color: #0056b3;
    }
    .hidden {
      display: none;
    }
    .message {
      margin-top: 15px;
      font-weight: 600;
      text-align: center;
      min-height: 1.2em;
      user-select: none;
    }
    .message.error {
      color: #d93025;
      animation: shake 0.3s ease;
    }
    .message.success {
      color: #2e7d32;
    }
    @keyframes shake {
      0% { transform: translateX(0); }
      25% { transform: translateX(-6px); }
      50% { transform: translateX(6px); }
      75% { transform: translateX(-6px); }
      100% { transform: translateX(0); }
    }

    /* OTP container and input boxes */
    .otp-container {
      display: flex;
      justify-content: center;
      gap: 10px;
      margin-top: 10px;
    }
    .otp-box {
      width: 45px;
      height: 50px;
      font-size: 28px;
      font-weight: 600;
      text-align: center;
      border: 2px solid #ddd;
      border-radius: 8px;
      transition: border-color 0.3s ease;
      box-sizing: border-box;
    }
    .otp-box:focus {
      outline: none;
      border-color: #007bff;
      box-shadow: 0 0 8px rgba(0, 123, 255, 0.3);
    }
  </style>
</head>
<body>

  <div class="container">
    <form id="loginForm" autocomplete="off">
      <h2>Login</h2>
      <div class="form-group">
        <label for="mobileNumber">Mobile Number</label>
        <input type="tel" id="mobileNumber" name="mobileNumber" required pattern="[0-9]{10}" placeholder="Enter your 10-digit mobile number" />
      </div>
      <button type="submit">Send OTP</button>
      <div id="loginMessage" class="message"></div>
    </form>

    <form id="otpForm" class="hidden" autocomplete="off">
      <h2>Enter OTP</h2>
      <label>One-Time Password</label>
      <div class="otp-container">
        <input type="text" maxlength="1" class="otp-box" />
        <input type="text" maxlength="1" class="otp-box" />
        <input type="text" maxlength="1" class="otp-box" />
        <input type="text" maxlength="1" class="otp-box" />
      </div>
      <button type="submit" style="margin-top: 20px;">Verify OTP</button>
      <!-- OTP re-send button -->
  <button type="button" id="resendOtpBtn" style="margin-top: 10px; background: #f1c40f; color: #222; font-size: 16px;">Resend OTP (<span id="resendTimer">30</span>s)</button>
  <div id="otpMessage" class="message"></div>
</form>
      <div id="otpMessage" class="message"></div>
  </div>

  <script>
  const loginForm = document.getElementById('loginForm');
  const otpForm = document.getElementById('otpForm');
  const loginMessage = document.getElementById('loginMessage');
  const otpMessage = document.getElementById('otpMessage');

  loginForm.addEventListener('submit', async (e) => {
    e.preventDefault();
    loginMessage.textContent = '';
    loginMessage.classList.remove('error', 'success');

    const mobile = loginForm.mobileNumber.value.trim();

    if (!/^\d{10}$/.test(mobile)) {
      loginMessage.textContent = 'Please enter a valid 10-digit mobile number.';
      loginMessage.classList.add('error');
      return;
    }

    try {
      const response = await fetch("http://103.38.50.113:8080/BikeApp/generateMobileOtp", {
        method: 'POST',
        headers: {
          'Content-Type': 'application/x-www-form-urlencoded'
        },
        body: new URLSearchParams({
          phoneNumber: mobile
        })
      });

      const result = await response.text();

      if (response.ok && result.toLowerCase().includes("success")) {
        window.currentMobileNumber = mobile;
        loginForm.mobileNumber.value = '';
        loginForm.classList.add('hidden');
        otpForm.classList.remove('hidden');
        otpMessage.textContent = '';
        otpMessage.classList.remove('error', 'success');
        focusFirstOtpBox();
      } else {
        loginMessage.textContent = 'Failed to send OTP. Try again.';
        loginMessage.classList.add('error');
      }
    } catch (error) {
      console.error(error);
      loginMessage.textContent = 'Something went wrong. Please try again.';
      loginMessage.classList.add('error');
    }
  });

  // Handle OTP boxes automatically moving focus
  const otpBoxes = otpForm.querySelectorAll('.otp-box');

  otpBoxes.forEach((box, idx) => {
    box.addEventListener('input', (e) => {
      const value = box.value;
      if (!/^\d$/.test(value)) {
        box.value = '';
        return;
      }
      if (idx < otpBoxes.length - 1 && value.length === 1) {
        otpBoxes[idx + 1].focus();
      }
    });

    box.addEventListener('keydown', (e) => {
      if (e.key === 'Backspace' && box.value === '' && idx > 0) {
        otpBoxes[idx - 1].focus();
      }
    });
  });

  function focusFirstOtpBox() {
    otpBoxes.forEach(box => box.value = '');
    otpBoxes[0].focus();
  }

  otpForm.addEventListener('submit', async (e) => {
    e.preventDefault();
    otpMessage.textContent = '';
    otpMessage.classList.remove('error', 'success');

    let enteredOTP = '';
    otpBoxes.forEach(box => {
      enteredOTP += box.value;
    });

    if (enteredOTP.length < 4) {
      otpMessage.textContent = 'Please enter the complete 4-digit OTP.';
      otpMessage.classList.add('error');
      return;
    }

    try {
      const response = await fetch("http://103.38.50.113:8080/BikeApp/validateMobileOtp", {
        method: 'POST',
        headers: {
          'Content-Type': 'application/x-www-form-urlencoded'
        },
        body: new URLSearchParams({
          phoneNumber: window.currentMobileNumber,
          otp: enteredOTP
        })
      });

      const result = await response.text();

      if (response.ok && result.toLowerCase().includes("success")) {
        otpMessage.classList.add('success');
        otpMessage.textContent = 'OTP verified successfully! Redirecting...';

        setTimeout(() => {
          window.location.href = 'http://localhost:8080/applicationLocation';
        }, 1500);
      } else {
        otpMessage.classList.add('error');
        otpMessage.textContent = 'Invalid OTP. Please try again.';
        focusFirstOtpBox();
      }
    } catch (error) {
      console.error(error);
      otpMessage.textContent = 'Error verifying OTP. Try again.';
      otpMessage.classList.add('error');
    }
  });
</script>

<script>
const resendOtpBtn = document.getElementById('resendOtpBtn');
const resendTimerSpan = document.getElementById('resendTimer');

// Initially disable resend button for 30s
let resendCountdown = 30;
let resendTimerInterval = null;

function startResendTimer() {
  resendOtpBtn.disabled = true;
  resendCountdown = 30;
  resendTimerSpan.textContent = resendCountdown;
  resendOtpBtn.style.opacity = 0.7;
  resendOtpBtn.style.cursor = "not-allowed";
  resendTimerInterval = setInterval(() => {
    resendCountdown--;
    resendTimerSpan.textContent = resendCountdown;
    if (resendCountdown <= 0) {
      clearInterval(resendTimerInterval);
      resendOtpBtn.disabled = false;
      resendOtpBtn.style.opacity = 1;
      resendOtpBtn.style.cursor = "pointer";
      resendTimerSpan.textContent = "0";
    }
  }, 1000);
}

// Call timer every time user lands on OTP form
function showOtpForm() {
  loginForm.classList.add('hidden');
  otpForm.classList.remove('hidden');
  otpMessage.textContent = '';
  otpMessage.classList.remove('error', 'success');
  focusFirstOtpBox();
  startResendTimer();
}

loginForm.addEventListener('submit', async (e) => {
  // ... your existing code ...
      if (response.ok && result.toLowerCase().includes("success")) {
        window.currentMobileNumber = mobile;
        loginForm.mobileNumber.value = '';
        showOtpForm();
      } else {
        // ... existing code ...
      }
  // ... rest of event handler ...
});

resendOtpBtn.addEventListener('click', async function() {
  // Only allow resend if not disabled
  if (resendOtpBtn.disabled) return;

  otpMessage.textContent = '';
  otpMessage.classList.remove('error', 'success');
  resendOtpBtn.textContent = 'Resending...';

  try {
    const response = await fetch("http://103.38.50.113:8080/BikeApp/generateMobileOtp", {
      method: 'POST',
      headers: {
        'Content-Type': 'application/x-www-form-urlencoded'
      },
      body: new URLSearchParams({
        phoneNumber: window.currentMobileNumber
      })
    });

    const result = await response.text();

    if (response.ok && result.toLowerCase().includes("success")) {
      otpMessage.textContent = 'OTP resent successfully!';
      otpMessage.classList.add('success');
    } else {
      otpMessage.textContent = 'Failed to resend OTP. Try again.';
      otpMessage.classList.add('error');
    }
  } catch (error) {
    otpMessage.textContent = 'Could not resend OTP.';
    otpMessage.classList.add('error');
  }
  resendOtpBtn.innerHTML = `Resend OTP (<span id="resendTimer">30</span>s)`;
  resendTimerSpan = document.getElementById('resendTimer'); // Get new span reference
  startResendTimer();
});

</script>

</body>
</html>