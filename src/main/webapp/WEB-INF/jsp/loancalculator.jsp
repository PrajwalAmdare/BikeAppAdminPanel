<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
	<head>
		<meta charset="ISO-8859-1" />
		<title>Loan Calculator</title>
		<link rel="stylesheet" href="css/admin.css" />
		<script
		  src="https://kit.fontawesome.com/ae73087723.js"
		  crossorigin="anonymous"
		></script>
		<link
		  href="https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css"
		  rel="stylesheet"
		/>
		<script src="https://cdnjs.cloudflare.com/ajax/libs/apexcharts/3.46.0/apexcharts.min.js"></script>
		<link
		  rel="stylesheet"
		  href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css"
		/>
		<script
		  src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.11.8/dist/umd/popper.min.js"
		  integrity="sha384-I7E8VVD/ismYTF4hNIPjVp/Zjvgyol6VFvRkX/vR+Vc4jQkC+hVqc2pM8ODewa9r"
		  crossorigin="anonymous"
		></script>
		<script
		  src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.min.js"
		  integrity="sha384-0pUGZvbkm6XF6gxjEnlmuGrJXVbNuzT9qBBavbLwCsOGabYfZo0T0to5eqruptLy"
		  crossorigin="anonymous"
		></script>
	
		<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.5.1/jquery.min.js"></script>
	  </head>
	
<body>
	<jsp:include page="sidenav.jsp"></jsp:include>
		<jsp:include page="header.jsp"></jsp:include>
		<main id="main" class="main">
			<div class="container1">
			  <h1
				style="
				  padding-top: 50px;
				  margin-bottom: 30px;
				  text-align: center;
				  font-weight: 600;
				  font-size: 30px;
				"
			  >
				Loan Calculator with Down Payment
			  </h1>
			  <form id="emiForm">
				<div class="row" id="emiContainer">
				  <div class="col-lg-3">
					<div class="d-flex flex-column formFields">
					  <label for="principal">Enter Bike Price (₹)</label>
					  <input
						type="text"
						name="principal"
						id="principal"
						placeholder="Eg. 250000"
						type="number"
						required="required"
					  />
					</div>
				  </div>
				  <div class="col-lg-3">
					<div class="d-flex flex-column formFields">
					  <label for="downPayment">Enter Down Payment (₹)</label>
					  <input
						type="text"
						name="downPayment"
						id="downPayment"
						placeholder="Eg. 20000"
						type="number"
						required="required"
					  />
					</div>
				  </div>
				  <div class="col-lg-3">
					<div class="d-flex flex-column formFields">
					  <label for="termMonths">Enter Loan Term (In Months)</label>
					  <input
						type="text"
						name="termMonths"
						id="termMonths"
						placeholder="Eg. 5"
						type="number"
						required="required"
					  />
					</div>
				  </div>
				  <div class="col-lg-3">
					<div class="d-flex flex-column formFields">
					  <label for="annualRate">Enter Interest Rate PA(%)</label>
					  <input
						type="text"
						name="annualRate"
						id="annualRate"
						placeholder="Eg. 10"
						type="number"
						required="required"
					  />
					</div>
				  </div>
				</div>
	  
				<div class="row">
				  <div class="col-12 text-center">
					<button
					  id="saveBtn"
					  onclick="computeEMI()"
					  type="button"
					  class="btnStyle bg-primary"
					>
					  Calculate EMI
					</button>
				  </div>
				</div>
				<!-- <div class="mastercont2">
							  <div style="margin: 20px; display: flex; flex-direction: column;">
								  <label style="font-size: 13px; margin-bottom: 7px">Enter
									  Bike Price ( &#x20B9;)</label> <input id="principal" name="principal"
									  type="number" required="required"
									  style="padding: 10px; border-radius: 5px; border: 1px solid #bfb8b8">
							  </div>
	  
							  <div style="margin: 20px; display: flex; flex-direction: column;">
								  <label style="font-size: 13px; margin-bottom: 7px">Enter
									  Down Payment ( &#x20B9;)</label> <input id=""
									  name="downPayment" type="number" required="required"
									  style="padding: 10px; border-radius: 5px; border: 1px solid #bfb8b8">
							  </div>
	  
							  <div style="margin: 20px; display: flex; flex-direction: column;">
								  <label style="font-size: 13px; margin-bottom: 7px">Enter
									  Loan Term (In Months)</label> <input id="" name="termMonths"
									  type="number" required="required"
									  style="padding: 10px; border-radius: 5px; border: 1px solid #bfb8b8">
							  </div>
	  
							  <div style="margin: 20px; display: flex; flex-direction: column;">
								  <label style="font-size: 13px; margin-bottom: 7px">Enter
									  Interest Rate PA(%)</label> <input id=""
									  name="annualRate" type="number" step="0.01" required="required"
									  style="padding: 10px; border-radius: 5px; border: 1px solid #bfb8b8">
							  </div>
						  </div> -->
	  
				<!-- Calculate Button -->
				<!-- <div style="margin-top: 50px; display: flex; justify-content: center">
				  <button
					type="button"
					style="
					  border-radius: 5px;
					  width: 150px;
					  color: #fff;
					  border: none;
					  padding: 10px;
					  background-color: #4c8aed;
					"
				  >
					Calculate EMI
				  </button>
				</div> -->
			  </form>
			</div>
			 <div id="results" class="row p-2 py-3 mt-4 bg-white shadow-sm" style="display: flex; justify-content: space-between; font-family: 'Poppins', sans-serif; border-radius: 5px;">
			  <!-- Display Result -->
			 
			  <div style="margin-left: 30px;">
				  <div style="margin-top: 30px; margin-bottom: 30px;">
					  <p id="emi" class="m-0" style="font-weight: 500; font-size: 15px;"></p>
				  </div>
		  
				 <div style="margin-top: 30px; margin-bottom: 30px;">
				  <p id="taxableAmount" class="m-0" style="font-weight: 500; font-size: 15px;"></p>
				 </div>
			  </div>
	  
			  <div style="margin-right: 30px;">
				  <div style="margin-top: 30px; margin-bottom: 30px;">
					  <p id="finalAmount" class="m-0" style="font-weight: 500; font-size: 15px;"></p>
				  </div>
		  
				  <div style="margin-top: 30px; margin-bottom: 30px;">
					  <p id="extraAmount" class="m-0" style="font-weight: 500; font-size: 15px;"></p>
				  </div>
			  </div>
			</div>
		  </main>
	  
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

	   
	    document.getElementById('extraAmount').textContent = "Intrest Amount: " + extraAmount.toFixed(2);
	    document.getElementById('finalAmount').textContent = "Total Amount To Be Paid: " + finalAmount.toFixed(2);
	    document.getElementById('taxableAmount').textContent = "Taxable Amount: " + taxableAmount.toFixed(2);
	    document.getElementById('emi').textContent = "Monthly EMI : " + emi.toFixed(2);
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