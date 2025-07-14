<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1" />
<title>Add Advertisement Banner</title>
<link rel="stylesheet" href="css/admin.css" />
<script src="https://kit.fontawesome.com/ae73087723.js"
	crossorigin="anonymous"></script>
<link href="https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css"
	rel="stylesheet" />
<script
	src="https://cdnjs.cloudflare.com/ajax/libs/apexcharts/3.46.0/apexcharts.min.js"></script>
<link rel="stylesheet"
	href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css" />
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

<style>
.select-btn1, .select-btn2, .select-btn3, .select-btn4 {
	display: flex;
	justify-content: space-between;
	align-items: center;
	padding: 8px;
	border: 1px solid rgb(224, 224, 224);
	font-family: "Poppins", sans-serif;
	cursor: pointer;
	border-radius: 5px;
	font-size: 14px;
	color: rgb(110, 110, 110);
	transition: all 0.8s ease-in-out linear;
}

.content {
	position: absolute;
	top: 100%;
	left: 0;
	right: 0;
	background-color: #fff;
	border: 1px solid #ccc;
	display: none;
	z-index: 999;
}

.search {
	display: flex;
	align-items: center;
	padding: 10px;
}

.search input {
	width: 100%;
	padding: 5px;
}

.options {
	max-height: 200px;
	overflow-y: auto;
	list-style: none;
	padding: 0;
	margin: 0;
}

.options li {
	padding: 10px;
	cursor: pointer;
}

.options li:hover {
	background-color: #f0f0f0;
}
</style>

<body>
	<jsp:include page="sidenav.jsp"></jsp:include>
	<jsp:include page="header.jsp"></jsp:include>
	<main id="main" class="main">
		<div class="pagetitle">
			<h1>Add Contact Number </h1>
			<nav>
				<ol class="breadcrumb">
					<li class="breadcrumb-item"><a href=""> <i
							class="fa-regular fa-address-book"></i>
					</a></li>
					<li class="breadcrumb-item action">Add Contact Number</li>
				</ol>
			</nav>
		</div>
		<div>
			<form id="formid">
				
				<div class="row">
					<div class="col-lg-3">
						<div class="d-flex flex-column formFields">
							<label for="">Enter Phone No</label> <input type="number"
								name="tollFreeNo" id="tollFreeNo" required="required"
								placeholder="123456789"   oninput="validatePhoneNumber(this)"
                                     pattern="[0-9]{10}"/>
                                     <span id="phoneError" style="color: red; display: none;">Please enter a valid 10-digit phone number.</span>
                                     
						</div>
					</div>
					
					<div class="col-lg-3 d-flex align-items-center">
						<button id="saveBtn" class="btnStyle bg-primary">Save</button>
					</div>
				</div>
			</form>
		</div>

		<div class="dashboard mt-5">
			<div class="row">
				<div class="col-lg-12">
					<div class="card recent-sales overflow-auto">
						<div class="card-body p-0"
							style="height: 500px; width: 100%; overflow: auto">
							<table class="table table-borderless datatable">
								<thead class="table-light"
									style="position: sticky; top: 0; left: 0">
									<tr style="font-family: 'Poppins', sans-serif">
										<th>Sr No</th>
										<th>Contact Number</th>
										<th>Action</th>
									</tr>
								</thead>
								<tbody class="tablebody" id="bannerTableBody"></tbody>
							</table>
						</div>
					</div>
				</div>
			</div>
		</div>

	</main>
	<script src="js/adminscript.js"></script>
	<script src="js/contactNo.js"></script>


</body>
</html>
