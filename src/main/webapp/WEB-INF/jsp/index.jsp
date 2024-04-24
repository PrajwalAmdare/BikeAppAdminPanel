<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
<link rel="stylesheet" type="text/css" href="css/admin.css">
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
<style>
@charset "ISO-8859-1";

@import
	url('https://fonts.googleapis.com/css2?family=Poppins:wght@200;300;400;500;600;700;800;900&display=swap')
	;

* {
	padding: 0;
	margin: 0;
	box-sizing: border-box;
}

a {
	text-decoration: none;
}

li {
	list-style: none;
}

body {
	/* background-color: rgb(244, 244, 244); */
	background-color: #f7f7f7;
	font-family: 'Poppins', sans-serif;
}

.Container {
	width: 100%;
	height: 100%;
	margin-top: 50px
}

.cont2 {
	display: grid;
	grid-template-columns: 1fr 1fr 1fr 1fr;
	grid-gap: 20px;
}

.TableContainer {
	margin-top: 20px;
	background: #fff;
	border-radius: 7px;
	border: 1.5px solid #e8e8e8;
	padding: 20px;
	cursor: pointer;
	overflow: scroll;
}

.MainTable {
	border-collapse: collapse;
	text-align: center;
	overflow: auto;
	cursor: pointer;
	width: 100%;
}

.image-gallery {
	display: flex;
	flex-wrap: wrap;
}

.big-image {
	
}

.thumbnail {
	width: 100px;
	margin: 5px;
	cursor: pointer;
}

.thumbnail img {
	width: 100%;
	border: 3px solid transparent;
}

.thumbnail.selected img {
	border-color: #0274be;
	/* Change border color as needed */
}

@media screen and (max-width: 1000px) {
	.container2 {
		grid-template-columns: 100%;
	}
}

.TableContainer::-webkit-scrollbar {
	width: 20px;
}

.TableContainer::-webkit-scrollbar-track {
	background: #f1f1f1;
}

.TableContainer::-webkit-scrollbar-thumb {
	background: #888;
}

.TableContainer::-webkit-scrollbar-thumb:hover {
	background: #555;
}

.tableheading th {
	padding: 1rem;
	text-transform: capitalize;
	letter-spacing: 0.1rem;
	font-size: 0.9rem;
	font-weight: 600;
	color: white;
	background-color: #0274be;
}

.tablebody {
	padding: 1rem 1.8rem;
	font-weight: 500;
	font-size: 13.5px;
}

.cards:active {
	border: 3px solid #0274be;
}

.smallCard {
	width: 100%;
	padding: 30px;
	border-radius: 20px;
	box-shadow: 0 7px 25px rgba(0, 0, 0, 0.08);
	display: flex;
	justify-content: space-between;
	align-items: center;
	cursor: pointer;
	background-color: #0274be;
}

.smallCard:hover {
	background: #13d52d;
	transition: .8s ease;
}

.smallCard:hover .cardContent h2 {
	color: white;
}

.smallCard:hover .cardContent span {
	color: white;
}

.smallCard:hover .icons {
	color: white;
}

.cardContent h2 {
	color: white;
}

.cardContent span {
	color: white;
	font-size: 13px;
}

.icons {
	font-size: 5rem;
	color: white;
}

@media screen and (max-width: 1000px) {
	.container2 {
		grid-template-columns: 1fr;
	}
}
</style>
<body>
	<jsp:include page="sidenav.jsp"></jsp:include>
	<section id="content">
		<jsp:include page="header.jsp"></jsp:include>
		<main>
			<div class="container">
				<div class="cont2" style="margin-top: 50px">
					<div class='smallCard' onclick="navigatetobuy()">
						<div class='cardContent'>
							<label id="" name=""
								style="display: block; font-size: 35px; font-weight: 500; color: white">585</label>
							<label   style="display: block; font-size: 35px; font-weight: 500; color: white">${countRegisteredBuyer}</label>
							<span>Total Registered Buyers</span>
						</div>
						<div>
							<i class="fa-solid fa-cart-shopping icons"
								style="font-size: 4.5rem"></i>
						</div>
					</div>
					<div class='smallCard' onclick="navigatetosell()">
						<div class='cardContent'>
							<label id="" name=""
								style="display: block; font-size: 35px; font-weight: 500; color: white">585</label>
							<label id="" name="" style="display: block; font-size: 35px; font-weight: 500; color: white">${countRegisteredSellers}</label>
							<span>Total Registered Sellers</span>
						</div>
						<div>
							<i class="fa-solid fa-image-portrait icons"></i>
						</div>
					</div>
					<div class='smallCard' onclick="navigatetoenquiry()">
						<div class='cardContent'>
							<label id="" name=""
								style="display: block; font-size: 35px; font-weight: 500; color: white">585</label>
							<label id="" name="" style="display: block; font-size: 35px; font-weight: 500; color: white">${countRegisteredSellers}</label>
							<span>Enquiry for Sale</span>
						</div>
						<div>
							<i class="fa-solid fa-magnifying-glass icons"></i>
						</div>
					</div>
					<div class='smallCard' onclick="navigatetoregister()">
						<div class='cardContent'>
							<label id="" name=""
								style="display: block; font-size: 35px; font-weight: 500; color: white">585</label>
							<label id="" name="" style="display: block; font-size: 35px; font-weight: 500; color: white">${countRegisteredSellers}</label>
							<span>Bikes Registered</span>
						</div>
						<div>
							<i class="fa-solid fa-address-card icons"></i>
						</div>
					</div>
					<!-- <div class='smallCard' onclick="navigatetosold()">
						<div class='cardContent'>
							<h2>5</h2>
							<label id="" name=""
								style="display: block; font-size: 35px; font-weight: 500; color: white">585</label>
							<span>Bikes Sold</span>

						</div>
						<div>
							<i class="fa-solid fa-circle-check icons"></i>
						</div>
					</div> -->

				</div>
			</div>
		</main>
	</section>
	<script>
		function navigatetobuy() {
			window.location.href = "buyers";
		}
		function navigatetosell() {
			window.location.href = "sellers";
		}
		function navigatetoenquiry() {
			window.location.href = "enquiry";
		}
		function navigatetoregister() {
			window.location.href = "registered";
		}
		function navigatetosold() {
			window.location.href = "sold";
		}
	</script>
	<script src="js/adminscript.js"></script>
</body>
</html>