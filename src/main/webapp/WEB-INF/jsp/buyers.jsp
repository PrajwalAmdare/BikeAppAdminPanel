<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
	<head>
		<meta charset="UTF-8" />
		<meta name="viewport" content="width=device-width, initial-scale=1.0" />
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
		  href="https://cdn.jsdelivr.net/npm/bootstrap@4.0.0/dist/css/bootstrap.min.css"
		  integrity="sha384-Gn5384xqQ1aoWXA+058RXPxPg6fy4IWvTNh0E263XmFcJlSAwiGgFAW/dAiS6JXm"
		  crossorigin="anonymous"
		/>
		<link
		  rel="stylesheet"
		  href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css"
		/>
		<title>Admin Dashboard</title>
		<link rel="stylesheet" href="css/admin.css" />
		    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.5.1/jquery.min.js"></script>
		
	  </head>

<body onload="getAllBuyersData();">
	<jsp:include page="sidenav.jsp"></jsp:include>
		<jsp:include page="header.jsp"></jsp:include>
		<main id="main" class="main">
				<div class="pagetitle">
					<h1>Registered Users</h1>
					<nav>
					  <ol class="breadcrumb">
						<li class="breadcrumb-item">
						  <a href="/">
							<i class="bi bi-r-circle"></i>
						  </a>
						</li>
						<li class="breadcrumb-item action">Registered Users</li>
					  </ol>
					</nav>
				  </div>
				  <div class="row">
					<div class="col-lg-1">
						<div class="d-flex flex-column formFields">
							<label for="exampleFormControlSelect1">Records</label>
							<select class="form-control selectField" id="exampleFormControlSelect1">
								<option>1</option>
								<option>2</option>
								<option>3</option>
								<option>4</option>
								<option>5</option>
							</select>
						</div>
					</div>
					<div class="col-lg-2">
						<div class="d-flex flex-column formFields">
							<label for="">Enter User</label>
							<input type="text" name="" id="searchName" placeholder="Search By Buyer" oninput="searchByColumn(1, 'searchName');">
						</div>
					</div>
					<div class="col-lg-2">
						<div class="d-flex flex-column formFields">
							<label for="">Enter Name</label>
							<input type="text" name="" id="searchDob" placeholder="Search By DOB" oninput="searchByColumn(2, 'searchDob');">
						</div>
					</div>
					<div class="col-lg-2">
						<div class="d-flex flex-column formFields">
							<label for="">Enter Name</label>
							<input type="text" name="" id="searchEmail" placeholder="Search By Email" oninput="searchByColumn(3, 'searchEmail');">
						</div>
					</div>
					<div class="col-lg-2">
						<div class="d-flex flex-column formFields">
							<label for="">Enter Name</label>
							<input type="text" name="" id="searchMobile" placeholder="Search By Mobile" oninput="searchByColumn(4, 'searchMobile');">
						</div>
					</div>
				</div>
				<!-- <div
					style="display: flex; justify-content: space-between; flex-wrap: wrap;">
					<div style="margin-right: 20px;">
						<div style="display: inline;">
							<input type="text" placeholder="Search By Buyer" id="searchName"
								style="background: none; border: none; outline: none; border-bottom: 2px solid grey; padding: 12px;"
								oninput="searchByColumn(1, 'searchName');"> <span
								class="fa-solid fa-magnifying-glass iconmag"></span>
						</div>
					</div>
					
					<div style="margin-right: 20px;">
						<div style="display: inline;">
							<input type="text" placeholder="Search By dob" id="searchDob"
								style="background: none; border: none; outline: none; border-bottom: 2px solid grey; padding: 12px;"
								oninput="searchByColumn(2, 'searchDob');"> <span
								class="fa-solid fa-magnifying-glass iconmag"></span>
						</div>
					</div>
					
					<div style="margin-right: 20px;">
						<div style="display: inline;">
							<input type="text" placeholder="Search By Email" id="searchEmail"
								style="background: none; border: none; outline: none; border-bottom: 2px solid grey; padding: 12px;"
								oninput="searchByColumn(3, 'searchEmail');"> <span
								class="fa-solid fa-magnifying-glass iconmag"></span>
						</div>
					</div>
					
					<div style="margin-right: 20px;">
						<div style="display: inline;">
							<input type="text" placeholder="Search By Mobile" id="searchMobile"
								style="background: none; border: none; outline: none; border-bottom: 2px solid grey; padding: 12px;"
								oninput="searchByColumn(4, 'searchMobile');"> <span
								class="fa-solid fa-magnifying-glass iconmag"></span>
						</div>
					</div>
					
				</div> -->
				<!-- <div class='TableContainer'>
					<div class="tablestyle">
						<table class='MainTable'>
							<thead class='tableheading'>
								<tr>
									<th>Sr No</th>
									<th>Buyer Name</th>
									<th>DOB</th>
									<th>Email Id</th>
									<th>Mobile No</th>
									<th>Location</th>
									<th>Action</th>
								</tr>
							</thead>
							<tbody class='tablebody'  id="tableBodyBuyer">
								
							</tbody>
						</table>
					</div>
			</div> -->
			<div class="dashboard mt-5">
				<div class="row">
					<div class="col-lg-12">
						<div class="card recent-sales overflow-auto">
	
							<div class="card-body p-0 " style="height: 500px; width: 100%; overflow: auto;">
	
								<table class="table table-borderless datatable">
									<thead class='table-light' style="position: sticky; top: 0; left: 0;">
										<tr style="font-family: 'Poppins', sans-serif;text-align: center;">
											<th scope='col'>Sr No</th>
											<th scope='col'>User Name</th>
											<th scope='col'>Date of Birth</th>
											<th scope='col'>Email Id</th>
											<th scope="col">Mobile No</th>
											<th scope="col">Location</th>
											<th scope='col'>Action</th>
										</tr>
									</thead>
									<tbody id="tableBodyBuyer" style="font-family: 'Poppins', sans-serif;">
	
									</tbody>
								</table>
							</div>
						</div>
					</div>
				</div>
			</div>
		</main>
	<script src="js/adminscript.js"></script>
	<script src="js/buyer.js"></script>
</body>
</html>