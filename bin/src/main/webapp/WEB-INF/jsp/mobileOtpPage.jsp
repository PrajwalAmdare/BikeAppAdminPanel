<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Verify OTP</title>
<!-- Bootstrap 5 CSS -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">
<style>
body {
	background-color: #f8f9fa;
	height: 100vh;
	display: flex;
	align-items: center;
	justify-content: center;
	font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
}

.otp-container {
	max-width: 900px;
	width: 100%;
	background: #fff;
	border-radius: 12px;
	box-shadow: 0px 4px 15px rgba(0, 0, 0, 0.08);
	overflow: hidden;
}

.bikeLogo {
	width: 160px;
	height: 120px;
}

.left-panel {
	padding: 40px;
}

.otp-inputs {
	display: flex;
	justify-content: center;
	gap: 40px;
	margin: 20px 0;
}

.otp-inputs input {
	width: 50px;
	height: 50px;
	text-align: center;
	font-size: 20px;
	border-radius: 8px;
	border: 1px solid #b4b4b4;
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

<link
	href="https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/css/select2.min.css"
	rel="stylesheet" />
<script
	src="https://cdn.jsdelivr.net/npm/jquery@3.6.0/dist/jquery.min.js"></script>
<script
	src="https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/js/select2.min.js"></script>

</head>

<body>

	<div class="otp-container d-flex">
		<!-- Left Panel -->
		<div class="left-panel flex-fill">
			<div class="mb-4">
				<img src="assets/logo.png" alt="logo" class="mb-3 bikeLogo">
				<h3>Almost there !</h3>
				<p class="text-muted">Check your message inbox and input the
					verification code to verify your account.</p>
			</div>
			<form>
				<div class="otp-inputs">
					<input type="text" maxlength="1" oninput="moveNext(this, 'otp2')"
						id="otp1"> <input type="text" maxlength="1"
						oninput="moveNext(this, 'otp3')" id="otp2"> <input
						type="text" maxlength="1" oninput="moveNext(this, 'otp4')"
						id="otp3"> <input type="text" maxlength="1" id="otp4">
				</div>

				<div class="mb-3">
					<select id="cityDropdown" class="form-select">
						<option value="">Select City</option>
					</select>
				</div>
				<div class="mb-3">
					<button type="button" class="buttonStyle" onclick="verifyOtp()">Verify
						and continue</button>
				</div>
			</form>
		</div>

		<!-- Right Panel -->
		<div class="right-panel flex-fill d-lg-block d-none">
			<img src="assets/loginImage.jpg" alt="illustration"
				class="illustration">
			<h2>Make your dreams come true!</h2>
			<p>Lorem Ipsum is simply dummy text of the printing and
				typesetting industry.</p>
		</div>
	</div>

	<!-- Bootstrap JS -->
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

	<!-- OTP Auto Focus JS -->
	<script>
        const inputs = document.querySelectorAll(".otp-inputs input");

        inputs.forEach((input, index) => {
            input.addEventListener("input", () => {
                if (input.value.length === 1 && index < inputs.length - 1) {
                    inputs[index + 1].focus();
                }
            });

            input.addEventListener("keydown", (e) => {
                if (e.key === "Backspace") {
                    if (input.value === "" && index > 0) {
                        inputs[index - 1].focus();
                        inputs[index - 1].value = ""; // clear previous box
                    } else {
                        input.value = ""; // clear current box
                    }
                }
            });
        });
    </script>

	<script>
	function verifyOtp() {
	    let otp = "";
	    for (let i = 1; i <= 4; i++) {
	        otp += document.getElementById("otp" + i).value;
	    }

	    let phoneNumber = sessionStorage.getItem("phoneNumber");
	    let city = document.getElementById("cityDropdown").value || "";

	    if (!otp || otp.length < 4) {
	        alert("Please enter complete OTP");
	        return;
	    }

	    fetch("/validateMobileOtp?phoneNumber=" + encodeURIComponent(phoneNumber)
	          + "&otp=" + encodeURIComponent(otp)
	          + "&city=" + encodeURIComponent(city), {
	        method: "POST"
	    })
	    .then(res => res.json())
	    .then(data => {
	        if (data.status === "success") {
	            alert(data.message);

	            // ✅ Always take city from backend response (works for both existing & new users)
	            if (data.city) {
	                sessionStorage.setItem("city", data.city);
	            } else {
	                sessionStorage.setItem("city", city); // fallback
	            }

	            sessionStorage.setItem("userId", data.userId); // store userId also if needed

	            window.location.href = "/applicationHome";
	        } else {
	            alert(data.message || "Invalid OTP, try again.");
	        }
	    })
	    .catch(err => {
	        console.error(err);
	        alert("Something went wrong!");
	    });
	}



document.addEventListener("DOMContentLoaded", function () {
    const cityDropdown = document.getElementById("cityDropdown");

    // Fetch city list
    fetch("/getAllCitys")
        .then(response => response.json())
        .then(data => {
            let cities = data.AllCitys || [];

            cities.forEach(cityObj => {
                let option = document.createElement("option");
                option.value = cityObj.districtName;   // 👈 send name, not id
                option.textContent = cityObj.districtName;
                cityDropdown.appendChild(option);
            });


            // ✅ Initialize Select2 after options are loaded
            $('#cityDropdown').select2({
                placeholder: "Select City",
                dropdownParent: $('#cityDropdown').parent(),
                width: '100%',
                dropdownCssClass: "dropdown-below"
            });

           
        })
        .catch(error => console.error("Error loading cities:", error));
});
</script>

<script>
document.addEventListener("DOMContentLoaded", function () {
    let isExistingUser = sessionStorage.getItem("isExistingUser");

    const cityDropdown = document.getElementById("cityDropdown");

    if (isExistingUser === "true") {
        // disable for existing user
        cityDropdown.disabled = true;
    } else {
        // enable for new user
        cityDropdown.disabled = false;
    }
});
</script>

</body>
</html>
