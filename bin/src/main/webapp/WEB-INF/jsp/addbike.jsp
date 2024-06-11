<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Add Own Bike</title>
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

@media screen and (max-width:768px) {
	.tablestyle {
		width: 100%;
		overflow-y: scroll;
	}
}

.container1 {
	width: 100%;
	height: 100%;
}

.container2 {
	display: grid;
	grid-template-columns: 50% 50%;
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
	background-color: #2c2e3e;
}

.tablebody {
	padding: 1rem 1.8rem;
	font-weight: 500;
	font-size: 13.5px;
}

.cards:active {
	border: 3px solid #0274be;
}

.cont2 {
	display: grid;
	grid-template-columns: 1fr 1fr 1fr 1fr;
	grid-gap: 10px;
}

.cont3 {
	display: grid;
	grid-template-columns: 1fr 1fr;
	grid-gap: 10px;
}

@media screen and (max-width: 1000px) {
	.cont2 {
		grid-template-columns: 1fr;
	}
	.cont3 {
		grid-template-columns: 1fr;
	}
}

.imaview {
	width: 300px;
	height: 320px;
	border-radius: 20px;
	border: 2px dashed #bbb5ff;
	background: #f7f8ff;
	cursor: pointer;
	background-position: center;
	background-size: cover;
	text-align: center;
	margin-left: 70px;
}

.imaview img {
	max-width: 200px;
	margin-top: 25px;
}

.imaview span {
	display: block;
	font-size: 12px;
	margin-top: 15px;
	color: #777;
	text-align: center;
}
</style>
<body>
	<jsp:include page="sidenav.jsp"></jsp:include>
	<section id="content">
		<jsp:include page="header.jsp"></jsp:include>
		<main>
			<div class="container1">
				<h1
					style="padding-top: 50px; margin-bottom: 30px; text-align: center; font-weight: 600; font-size: 30px">ADD
					OWN BIKE</h1>
				<div>
					<form id="formid">
						<div class="cont2" style="margin-left: 20px">
							<div style="display: flex; flex-direction: column;">
								<label style="font-size: 13px; margin-bottom: 7px">Enter
									Seller Name</label> <input id="sellername" name="sellername"
									type="text" required="required"
									style="padding: 10px; border-radius: 5px; border: 1px solid #bfb8b8">
							</div>

							<div style="display: flex; flex-direction: column;">
								<label style="font-size: 13px; margin-bottom: 7px">Enter
									Phone No</label> <input id="phoneNo" name="phoneNo" type="text"
									required="required"
									style="padding: 10px; border-radius: 5px; border: 1px solid #bfb8b8">
							</div>

							<div style="display: flex; flex-direction: column;">
								<label style="font-size: 13px; margin-bottom: 7px">Enter
									Email</label> <input id="email" name="email" type="text"
									required="required"
									style="padding: 10px; border-radius: 5px; border: 1px solid #bfb8b8">
							</div>
							
							<div style="display: flex; flex-direction: column;">
								<label style="font-size: 13px; margin-bottom: 7px">Enter
									Location</label> <input id="location" name="location" type="text"
									required="required"
									style="padding: 10px; border-radius: 5px; border: 1px solid #bfb8b8">
							</div>
							
							<div style="display: flex; flex-direction: column;">
								<label style="font-size: 13px; margin-bottom: 7px">Enter
									Vehicle No</label> <input id="vehicalNo" name="vehicalNo" type="text"
									required="required"
									style="padding: 10px; border-radius: 5px; border: 1px solid #bfb8b8">
							</div>
							
							<div style="display: flex; flex-direction: column;">
								<label style="font-size: 13px; margin-bottom: 7px">
									Brand</label> <select id="brand" name="brand" onchange="getModelAccordingToBrand();"
									required="required" style="padding: 10px; border-radius: 5px; border: 1px solid #bfb8b8">
									<option>Select Brand</option>
									</select>
							</div>

							<div style="display: flex; flex-direction: column;">
								<label style="font-size: 13px; margin-bottom: 7px">
									Model</label> <select id="models" name="models" onchange="getVariantAccordingToModel();"
									required="required"
									style="padding: 10px; border-radius: 5px; border: 1px solid #bfb8b8">
									<option>Select Model</option>
									</select>
							</div>
							
							<div style="display: flex; flex-direction: column;">
								<label style="font-size: 13px; margin-bottom: 7px">
									Variant</label> <select id="veriant" name="veriant" type="text"
									required="required" readonly
									style="padding: 10px; border-radius: 5px; border: 1px solid #bfb8b8">
									<option>Select Variant</option>
									</select>
							</div>
							
							<div style="display: flex; flex-direction: column;">
								<label style="font-size: 13px; margin-bottom: 7px">Enter
									Color</label> <input id="colour" name="colour" type="text"
									required="required"
									style="padding: 10px; border-radius: 5px; border: 1px solid #bfb8b8">
							</div>
							
							<div style="display: flex; flex-direction: column;">
								<label style="font-size: 13px; margin-bottom: 7px">Enter
									Year Of Purchase</label> <input id="year" name="year" type="text"
									required="required"
									style="padding: 10px; border-radius: 5px; border: 1px solid #bfb8b8">
							</div>
							
							<div style="display: flex; flex-direction: column;">
								<label style="font-size: 13px; margin-bottom: 7px">Enter
									Driven Kilometers</label> <input id="drivenKms" name="drivenKms"
									type="text" required="required"
									style="padding: 10px; border-radius: 5px; border: 1px solid #bfb8b8">
							</div>

							<div style="display: flex; flex-direction: column;">
								<label style="font-size: 13px; margin-bottom: 7px">Enter
									Price</label> <input id="price" name="price" type="text"
									required="required"
									style="padding: 10px; border-radius: 5px; border: 1px solid #bfb8b8">
							</div>

	                       <div style="display: flex; flex-direction: column;">
								<label style="font-size: 13px; margin-bottom: 7px">
									Insurance Validation</label> <select id="insurance" name="insurance"
									required="required"
									style="padding: 10px; border-radius: 5px; border: 1px solid #bfb8b8">
									<option value="yes">Yes</option>
									<option value="no">No</option>
									</select>
							</div>
							
							 <div style="display: flex; flex-direction: column;">
								<label style="font-size: 13px; margin-bottom: 7px">
									Fuel</label> <select id="fuel" name="fuel"
									required="required"
									style="padding: 10px; border-radius: 5px; border: 1px solid #bfb8b8">
									<option value="Petrol">Petrol</option>
									<option value="Electric">Electric</option>
									</select>
							</div>
							
							 <div style="display: flex; flex-direction: column;">
								<label style="font-size: 13px; margin-bottom: 7px">
									No.Of Owner</label> <select id="noOfOwner" name="noOfOwner"
									required="required"
									style="padding: 10px; border-radius: 5px; border: 1px solid #bfb8b8">
									<option value="1st Ownership">1st Ownership</option>
									<option value="2nd Ownership">2nd Ownership</option>
									<option value="3rd Ownership">3rd Ownership</option>
									</select>
									
							</div>
							
							<div style="display: flex; flex-direction: column;">
								<label style="font-size: 13px; margin-bottom: 7px">Enter
									RTO</label> <input id="rto" name="rto" type="text"
									required="required"
									style="padding: 10px; border-radius: 5px; border: 1px solid #bfb8b8">
							</div>
							
							 <div style="display: flex; flex-direction: column;">
								<label style="font-size: 13px; margin-bottom: 7px">
									State</label> <select id="state" name="state"
									required="required"
									style="padding: 10px; border-radius: 5px; border: 1px solid #bfb8b8">
									<option value="">Select State</option>
									
									</select>
									
							</div>
							 <div style="display: flex; flex-direction: column;">
								<label style="font-size: 13px; margin-bottom: 7px">
									District</label> <select id="district" name="district"
									required="required"
									style="padding: 10px; border-radius: 5px; border: 1px solid #bfb8b8">
									<option value="">Select District</option>
									
									</select>
									
							</div>
							
						</div>
						<div class="cont3">
							<div style="margin-top: 50px; height: 100%;">
								<label for="bike1image" id="drop-area"> <input
									type="file" accept="image/*" name="bike1image" id="bike1image"
									hidden="hidden" onchange="bike1Preview();"
									style="background-size: cover; background-repeat: no-repeat;">
									<div class="imaview">
										<img src="uploads/upload.png" alt="upload_icon"
											id="bike1imagePreview">
										<p style="font-size: 16px;">
											Drag and drop or click here <br> to upload Bike image
										</p>
										<span>upload any images from desktop</span>
									</div>
								</label>
							</div>
							<div style="margin-top: 50px; height: 100%;">
								<label for="bike2image" id="drop-area"> <input
									type="file" accept="image/*" name="bike2image" id="bike2image"
									hidden="hidden" onchange="bike2Preview();"
									style="background-size: cover; background-repeat: no-repeat;">
									<div class="imaview">
										<img src="uploads/upload.png" alt="upload_icon"
											id="bike2imagePreview">
										<p style="font-size: 16px;">
											Drag and drop or click here <br> to upload Bike image
										</p>
										<span>upload any images from desktop</span>
									</div>
								</label>
							</div>
							<div style="margin-top: 50px; height: 100%;">
								<label for="bike3image" id="drop-area"> <input
									type="file" accept="image/*" name="bike3image" id="bike3image"
									hidden="hidden" onchange="bike3Preview();"
									style="background-size: cover; background-repeat: no-repeat;">
									<div class="imaview">
										<img src="uploads/upload.png" alt="upload_icon"
											id="bike3imagePreview">
										<p style="font-size: 16px;">
											Drag and drop or click here <br> to upload Bike image
										</p>
										<span>upload any images from desktop</span>
									</div>
								</label>
							</div>
							<div style="margin-top: 50px; height: 100%;">
								<label for="bike4image" id="drop-area"> <input
									type="file" accept="image/*" name="bike4image" id="bike4image"
									hidden="hidden" onchange="bike4Preview();"
									style="background-size: cover; background-repeat: no-repeat;">
									<div class="imaview">
										<img src="uploads/upload.png" alt="upload_icon"
											id="bike4imagePreview">
										<p style="font-size: 16px;">
											Drag and drop or click here <br> to upload Bike image
										</p>
										<span>upload any images from desktop</span>
									</div>
								</label>
							</div>
						</div>
						<div
							style="margin-top: 50px; display: flex; justify-content: center;">
							<button id="saveBtn"
								style="border-radius: 5px; width: 100px; color: #fff; border: none; padding: 10px; background-color: #4c8aed">Save</button>
						</div>
					</form>
				</div>
				<!-- <div class='TableContainer'>
					<div class="tablestyle">
						<table class='MainTable'>
							<thead class='tableheading'>
								<tr>
									<th>Sr No</th>
									<th>Brand</th>
									<th>Model</th>
									<th>Action</th>
								</tr>
							</thead>
							<tbody class='tablebody' id="">
								<tr>
									<td>1</td>
									<td></td>
									<td></td>
									<td><a><i class="fa-solid fa-trash"
											style="color: #eb070f; font-size: 18px; margin-top: 20px"></i></a></td>
								</tr>
							</tbody>
						</table>
					</div>
				</div> -->
				<!-- <div
					style="display: flex; justify-content: center; margin-top: 20px">
					<button
						style="cursor: pointer; background-color: #13d52d; color: #ffffff; border-radius: 5px; padding: 15px; width: 100px; border: none">Update</button>
				</div> -->
			</div>
		</main>
	</section>
	<script src="js/adminscript.js"></script>
	<script src="js/addbike.js"></script>

</body>
</html>