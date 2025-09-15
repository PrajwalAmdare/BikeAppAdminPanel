<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Location</title>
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
<link
	href="https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/css/select2.min.css"
	rel="stylesheet" />
<script
	src="https://cdn.jsdelivr.net/npm/jquery@3.6.0/dist/jquery.min.js"></script>
<script
	src="https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/js/select2.min.js"></script>

</head>

<body>

	<div class="d-flex justify-content-center align-items-center"
		style="min-height: 100vh;">
		<div class="login-container d-flex">
			<!-- Left Panel -->
			<div class="left-panel flex-fill">
				<div class="mb-4">
					<img src="assets/logo.png" alt="logo" class="mb-3 bikeLogo">
					<h3>Choose your city</h3>
					<p class="text-muted">Log in to your account by entering your
						mobile number</p>
				</div>
				<form>
					<div class="mb-3">
						<select id="cityDropdown" class="form-select">
							<option value="">Select City</option>
						</select>
					</div>
					<div class="mb-3">
						<button type="submit" class="buttonStyle">Continue</button>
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
	</div>

	<!-- Bootstrap JS -->
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

	<script>
document.addEventListener("DOMContentLoaded", function () {
    const cityDropdown = document.getElementById("cityDropdown");

    // Fetch city list
    fetch("/getAllCitys")
        .then(response => response.json())
        .then(data => {
            let cities = data.AllCitys;

            cities.forEach(cityObj => {
                let option = document.createElement("option");
                option.value = cityObj.id;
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

// Continue button
function continueWithCity() {
    let selectedCity = document.getElementById("cityDropdown").value;
    if (!selectedCity) {
        alert("Please select a city!");
        return;
    }

    sessionStorage.setItem("selectedCity", selectedCity);

    alert("You selected city: " + selectedCity);
    // window.location.href = "/nextPage";
}
</script>

</body>

</html>