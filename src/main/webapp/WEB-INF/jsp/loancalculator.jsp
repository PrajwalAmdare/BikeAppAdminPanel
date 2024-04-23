<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Add Brand</title>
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
			<div class="Container">
				<h1
					style="margin-bottom: 30px; text-align: center; font-weight: 600; font-size: 30px">LOAN
					CALCULATOR</h1>
				<div>
				<form id="formid">
					<div class="mastercont2" style="margin-left: 20px; margin-right: 20px">
						<div style="display: flex; flex-direction: column;">
							<label style="font-size: 13px; margin-bottom: 7px">Enter
								Bike Price</label> <input id="brand" name="brand" type="text" required="required"
								style="padding: 10px; border-radius: 5px; border: 1px solid #bfb8b8">
						</div>
						<div style="display: flex; flex-direction: column;">
							<label style="font-size: 13px; margin-bottom: 7px">Enter
								Down Payment</label> <input id="model" name="model" type="text" required="required"
								style="padding: 10px; border-radius: 5px; border: 1px solid #bfb8b8">
						</div>
						<div style="display: flex; flex-direction: column;">
							<label style="font-size: 13px; margin-bottom: 7px">Enter
								Loan Term</label> <input id="veriant" name="veriant" type="text" required="required"
								style="padding: 10px; border-radius: 5px; border: 1px solid #bfb8b8">
						</div>
						<div style="display: flex; flex-direction: column;">
							<label style="font-size: 13px; margin-bottom: 7px">Enter
								Rate of Intrest</label> <input id="veriant" name="veriant" type="text" required="required"
								style="padding: 10px; border-radius: 5px; border: 1px solid #bfb8b8">
						</div>
						<div style="display: flex; flex-direction: column;">
							<label style="font-size: 13px; margin-bottom: 7px">
								EMI'S</label> <input id="veriant" name="veriant" type="text" required="required"
								style="padding: 10px; border-radius: 5px; border: 1px solid #bfb8b8">
						</div>
					</div>
					<div
						style="margin-top: 50px; display: flex; justify-content: center;">
						<button id="saveBtn"
							style="border-radius: 5px; width: 100px; color: #fff; border: none; padding: 10px; background-color: #4c8aed">Calculate</button>
					</div>
					</form>
				</div>
				<!-- <div
					style="display: flex; justify-content: center; margin-top: 20px">
					<button
						style="cursor: pointer; background-color: #13d52d; color: #ffffff; border-radius: 5px; padding: 15px; width: 100px; border: none">Update</button>
				</div> -->
			</div>
		</main>
	</section>
	<script src="js/adminscript.js"></script>
    <script src="js/master.js"></script>
</body>
</html>