<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Loan Calculator</title>
<link rel="stylesheet" href="css/admin.css">
<script src="https://kit.fontawesome.com/ae73087723.js"
	crossorigin="anonymous"></script>
<link href='https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css'
	rel='stylesheet'>
<script
	src="https://cdnjs.cloudflare.com/ajax/libs/apexcharts/3.46.0/apexcharts.min.js"></script>
<link rel="stylesheet"
	href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
<script
	src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.11.8/dist/umd/popper.min.js"
	integrity="sha384-I7E8VVD/ismYTF4hNIPjVp/Zjvgyol6VFvRkX/vR+Vc4jQkC+hVqc2pM8ODewa9r"
	crossorigin="anonymous"></script>
<script
	src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.min.js"
	integrity="sha384-0pUGZvbkm6XF6gxjEnlmuGrJXVbNuzT9qBBavbLwCsOGabYfZo0T0to5eqruptLy"
	crossorigin="anonymous"></script>

<script
	src="https://ajax.googleapis.com/ajax/libs/jquery/3.5.1/jquery.min.js"></script>
</head>

<body>
	<jsp:include page="sidenav.jsp"></jsp:include>
	<section id="content">
		<jsp:include page="header.jsp"></jsp:include>
		<main>
			<div class="container1">
				<h1
					style="padding-top: 50px; margin-bottom: 30px; text-align: center; font-weight: 600; font-size: 30px">EMI
					Calculator with Down Payment</h1>
				<form id="emiForm">
					<div class="mastercont2">
						<div style="margin: 20px; display: flex; flex-direction: column;">
							<!-- Bike Price Input -->
							<label style="font-size: 13px; margin-bottom: 7px">Enter
								Bike Price ( &#x20B9;)</label> <input id="principal" name="principal"
								type="number" required="required"
								style="padding: 10px; border-radius: 5px; border: 1px solid #bfb8b8">
						</div>

						<div style="margin: 20px; display: flex; flex-direction: column;">
							<!-- Down Payment Input -->
							<label style="font-size: 13px; margin-bottom: 7px">Enter
								Down Payment ( &#x20B9;)</label> <input id="downPayment"
								name="downPayment" type="number" required="required"
								style="padding: 10px; border-radius: 5px; border: 1px solid #bfb8b8">
						</div>

						<div style="margin: 20px; display: flex; flex-direction: column;">
							<!-- Loan Term Input -->
							<label style="font-size: 13px; margin-bottom: 7px">Enter
								Loan Term (In Months)</label> <input id="termMonths" name="termMonths"
								type="number" required="required"
								style="padding: 10px; border-radius: 5px; border: 1px solid #bfb8b8">
						</div>

						<div style="margin: 20px; display: flex; flex-direction: column;">
							<!-- Interest Rate Input -->
							<label style="font-size: 13px; margin-bottom: 7px">Enter
								Bank Interest Rate Per Annum(%)</label> <input id="annualRate"
								name="annualRate" type="number" step="0.01" required="required"
								style="padding: 10px; border-radius: 5px; border: 1px solid #bfb8b8">
						</div>
					</div>

					<!-- Calculate Button -->
					<div
						style="margin-top: 50px; display: flex; justify-content: center;">
						<button type="button" id="saveBtn" onclick="computeEMI()"
							style="border-radius: 5px; width: 150px; color: #fff; border: none; padding: 10px; background-color: #4c8aed">Calculate
							EMI</button>
					</div>
				</form>
			</div>
			<div class="mastercont3" style="margin-top: 40px; margin-left: 20px">
				<!-- Display Result -->
				
					<p id="emi" style="font-size: 16px;"></p>
				<div></div>
				<div>
					<p id="taxableAmount" style="font-size: 16px;"></p>

				</div>
				<div></div>
				<div>
					<p id="finalAmount" style="font-size: 16px;"></p>

				</div>
				<div></div>
				<div>
					<p id="extraAmount" style="font-size: 16px;"></p>
				</div>
				<div></div>
			</div>
		</main>
	</section>
	<script src="js/adminscript.js"></script>
	<script>
	function computeEMI() {
	    var principal = parseFloat(document.getElementById('principal').value);
	    var annualRate = parseFloat(document.getElementById('annualRate').value);
	    var termMonths = parseInt(document.getElementById('termMonths').value);
	    var downPayment = parseFloat(document.getElementById('downPayment').value);

	    var taxableAmount = principal - downPayment;

	    var emi = calculateEMI(taxableAmount, annualRate, termMonths);

	    
	    if (isNaN(emi)) {
	        alert("Invalid EMI calculation. Check inputs.");
	        return;
	    }

	    var finalAmount = emi * termMonths;
	    var extraAmount = finalAmount - taxableAmount;

	   
	    document.getElementById('extraAmount').textContent = "Extra Amount To Be Paid: " + extraAmount.toFixed(2);
	    document.getElementById('finalAmount').textContent = "Total Amount To Be Paid: " + finalAmount.toFixed(2);
	    document.getElementById('taxableAmount').textContent = "Taxable Amount: " + taxableAmount.toFixed(2);
	    document.getElementById('emi').textContent = "Monthly EMI is: " + emi.toFixed(2);
	}

	function calculateEMI(taxableAmount, annualRate, termMonths) {
	    var monthlyRate = (annualRate / 100) / 12;
	    if (taxableAmount <= 0 || monthlyRate <= 0 || termMonths <= 0) {
	        return NaN; 
	    }
	    var emi = (taxableAmount * monthlyRate * Math.pow((1 + monthlyRate), termMonths)) / (Math.pow((1 + monthlyRate), termMonths) - 1);
	    return emi; 
	}

</script>
</body>
</html>