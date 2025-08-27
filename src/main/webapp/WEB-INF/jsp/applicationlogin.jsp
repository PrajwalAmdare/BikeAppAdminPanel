<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Login | LearnDo</title>
<!-- Bootstrap 5 CSS -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">
<style>
body {
	background-color: #f8f9fa;
	font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
}

.login-container {
	max-width: 900px;
	margin: 50px auto;
	background: #fff;
	border-radius: 12px;
	box-shadow: 0px 4px 15px rgba(0, 0, 0, 0.08);
	overflow: hidden;
}

.left-panel {
	padding: 40px;
}

.left-panel h3 {
	font-weight: 600;
}

.bikeLogo {
	width: 160px;
	height: 120px;
}

.form-control {
	border-radius: 8px;
	height: 50px;
}

.btn-custom {
	background-color: #2196f3;
	color: #fff;
	border-radius: 8px;
	padding: 12px;
	width: 100%;
	font-weight: 500;
}

.right-panel {
	background: #1e90ff;
	color: #fff;
	display: flex;
	flex-direction: column;
	justify-content: center;
	align-items: center;
	padding: 40px;
	text-align: center;
}

.right-panel h2 {
	font-weight: 700;
}

.illustration {
	width: 100%;
	max-width: 280px;
	margin-bottom: 20px;
}

.buttonStyle {
	width: 100%;
	background-color: #2196f3;
	color: #fff;
	border: none;
	border-radius: 8px;
	padding: 12px 16px;
	cursor: pointer;
	font-weight: 500;
}
</style>
</head>

<body>

	<div class="d-flex justify-content-center align-items-center"
		style="min-height: 100vh;">
		<div class="login-container d-flex">
			<!-- Left Panel -->
			<div class="left-panel flex-fill">
				<div class="mb-4">
					<img src="/assets/logo.png" alt="logo" class="mb-3 bikeLogo">
					<h3>Login</h3>
					<p class="text-muted">Log in to your account by entering your
						mobile number</p>
				</div>
				<form>
					<div class="mb-3">
						<input type="text" class="form-control" id="phoneNumber" name="phoneNumber"
							placeholder="Mobile Number">
					</div>
					
					<div class="mb-3">
						<button type="button" class="buttonStyle" onclick="sendOtp()">Send
							Otp</button>
					</div>
				</form>
			</div>

			<!-- Right Panel -->
			<div class="right-panel flex-fill d-lg-block d-none">
				<img src="/assets/loginImage.jpg" alt="illustration"
					class="illustration">
				<h2>Make your dreams come true!</h2>
				<p>Lorem Ipsum is simply dummy text of the printing and
					typesetting industry.</p>
			</div>
		</div>
	</div>

	<!-- Bootstrap JS -->
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>


	<script>
	function sendOtp() {
	    let phoneNumber = document.getElementById("phoneNumber").value;

	    if (!phoneNumber) {
	        alert("Please enter mobile number");
	        return;
	    }

	    fetch("/generateMobileOtp?phoneNumber=" + encodeURIComponent(phoneNumber), {
	        method: "POST"
	    })
	    .then(response => response.json())
	    .then(data => {
	        if (data.status === "success") {
	            alert(data.message);

	            // save info for OTP page
	            sessionStorage.setItem("phoneNumber", phoneNumber);
	            sessionStorage.setItem("isExistingUser", data.data.isExistingUser); // ✅ store user type

	            // go to OTP page
	            window.location.href = "/mobileOtpPage";
	        } else {
	            alert("Failed to send OTP. Try again.");
	        }
	    })
	    .catch(err => {
	        console.error(err);
	        alert("Something went wrong!");
	    });
	}

</script>

</body>
</html>