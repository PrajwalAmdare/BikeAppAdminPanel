<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Sidenav</title>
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
</head>
<body>
	<section id="sidebar">
		<div class="brandHead">
			<a href="/" class="brand"><i class="fa-solid fa-motorcycle"
				style="margin-left: 10px;"></i> <span
				style="font-weight: 600; margin-left: 10px">ADMIN</span> </a>
		</div>
		<ul class="side-menu">
			<li><a href="#" style="white; font-weight: 400"><i
					class="fa-solid fa-user icon"></i>Master <i
					class="fa-solid fa-caret-down icon-right"></i></a>
				<ul class="side-dropdown">
					<li><a href="varient"
						style="color: white; font-weight: 400"><i
							class="fa-solid fa-list" style="margin-right: 15px; color: white"></i>Varient Master</a></li>
					<li><a href="brand"
						style="color: white; font-weight: 400"><i
							class="fa-regular fa-user" style="margin-right: 15px; color: white"></i>Brand
							Master</a></li>
				</ul></li>
			<li><a href="./buyers"><i class="fa-solid fa-cart-shopping"
					style="margin-right: 25px; margin-left: 10px; font-size: 20px;"></i>Registered
					Buyers</a></li>
			<li><a href="./sellers"><i
					class="fa-solid fa-image-portrait"
					style="margin-right: 25px; margin-left: 10px; font-size: 20px;"></i>Registered
					Sellers</a></li>
			<li><a href="./enquiry"><i class="fa-solid fa-address-card"
					style="margin-right: 25px; margin-left: 10px; font-size: 20px;"></i>Enquiry
					for Sale</a></li>
			<li><a href="./registered"><i
					class="fa-solid fa-address-card"
					style="margin-right: 25px; margin-left: 10px; font-size: 20px;"></i>Bikes
					Registered</a></li>
			<li><a href="./sold"><i class="fa-solid fa-circle-check"
					style="margin-right: 25px; margin-left: 10px; font-size: 20px;"></i>Bikes
					Sold</a></li>
			<li><a href="./addbike"><i class="fa-solid fa-circle-check"
					style="margin-right: 25px; margin-left: 10px; font-size: 20px;"></i>Add
					Own Bike</a></li>
		</ul>
	</section>
</body>

</html>