<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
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
<style>
@charset "ISO-8859-1";

@import
	url('https://fonts.googleapis.com/css2?family=Poppins:wght@200;300;400;500;600;700;800;900&display=swap')
	;

.Container {
	width: 100%;
	height: 100%;
	margin-top: 50px
}

.container2 {
	display: grid;
	grid-template-columns: 1fr 1fr;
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
	width: 140px;
	height: 90px;
	margin: 5px;
	cursor: pointer;
}

.thumbnail img {
	width: 100%;
	height: 90px;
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
</style>
<body>
	<jsp:include page="sidenav.jsp"></jsp:include>
	<section id="content">
		<jsp:include page="header.jsp"></jsp:include>
		<main>
			<div class="Container">
				<h1
					style="margin-bottom: 30px; text-align: center; font-weight: 600; font-size: 30px">BIKES
					REGISTERED</h1>
				<div class='TableContainer'>
					<div class="tablestyle">
						<table class='MainTable'>
							<thead class='tableheading'>
								<tr>
									<th>Sr No</th>
									<th>Vehicle</th>
									<th>Year of Purchase</th>
									<th>Date of Entry</th>
									<th>Customer</th>
									<th>Total Price</th>
									<th>Show More Details</th>
								</tr>
							</thead>
							<tbody class='tablebody'>
								<tr style="text-align: center">
									<td>1</td>
									<td>
										<div
											style="display: flex; align-items: center; gap: 1rem; margin-top: 10px; text-align: center;">
											<img src="../../uploads/100.jpg" alt="220 Image"
												style="width: 40px; height: 40px; border-radius: 50%; object-fit: cover;">
											<label>Royal Enfield Classic 350</label>
										</div>
									</td>

									<td></td>
									<td></td>
									<td></td>
									<td></td>
									<td><a> <i class="fa-solid fa-eye" type="button"
											class="btn btn-primary" data-bs-toggle="modal"
											data-bs-target="#staticBackdrop" style="padding-right: 10px;"></i>
									</a></td>
								</tr>

								<div class="modal fade" id="staticBackdrop"
									data-bs-backdrop="static" data-bs-keyboard="false"
									tabindex="-1" aria-labelledby="staticBackdropLabel"
									aria-hidden="true">
									<div class="modal-dialog" style="max-width: 70%;">
										<div class="modal-content" style="width: 100%;">
											<div class="modal-header">
												<h1 class="modal-title fs-5" id="staticBackdropLabel">Bike
													Details</h1>
												<!-- <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button> -->
											</div>
											<div class="container2" style="grid-gap: 30px;">
												<div style="margin-top: 20px;">
													<div class="image-gallery" id="gallery3">
														<div
															style="display: flex; justify-content: center; align-items: center;"
															class="big-image">
															<img src="../../uploads/100.jpg" id="bike1imagePreview" name=""
																alt="Big Image" class="prevImage"
																style="width: 400px; height: 200px; margin-left: 40px" />
														</div>
														<div
															style="display: flex; flex-wrap: wrap; gap: 10px; margin-top: 20px;"
															class="thumbnails">
															<div
																style="box-shadow: 1px 2px 1px rgb(212, 209, 209); border-radius: 7px;"
																class="thumbnail" onclick="changeImage('../../uploads/100.jpg', this)">
																<img src="../../uploads/100.jpg" id="bike1imagePreview" name="" alt="3501"
																	style="padding: 5px;">
															</div>
															<div
																style="box-shadow: 1px 2px 1px rgb(212, 209, 209); border-radius: 7px;"
																class="thumbnail" onclick="changeImage('../../uploads/100.jpg', this)">
																<img src="../../uploads/100.jpg" id="bike2imagePreview" name="" alt="3502"
																	style="padding: 5px;">
															</div>
															<div
																style="box-shadow: 1px 2px 1px rgb(212, 209, 209); border-radius: 7px;"
																class="thumbnail" onclick="changeImage('../../uploads/103.jpg', this)">
																<img src="../../uploads/103.jpg" id="bike3imagePreview" name="" alt="3501"
																	style="padding: 5px;">
															</div>
															<div
																style="box-shadow: 1px 2px 1px rgb(212, 209, 209); border-radius: 7px;"
																class="thumbnail" onclick="changeImage('../../uploads/102.jpg', this)">
																<img src="../../uploads/102.jpg" id="bike4imagePreview" name="" alt="3502"
																	style="padding: 5px;">
															</div>
														</div>
													</div>

													<div style="margin-top: 30px; margin-left: 25px;">
														<div
															style="border-bottom: 1px solid #a3a4a6; display: flex; justify-content: space-between;">
															<h6 style="margin-left: 10px;">Engine Varient</h6>
															<label style="margin-right: 10px;" id="engineNo" name=""> <span>CC</span></label>
														</div>
														<div
															style="border-bottom: 1px solid #a3a4a6; display: flex; justify-content: space-between; margin-top: 10px">
															<h6 style="margin-left: 10px;">Engine No</h6>
															<label style="margin-right: 10px;" id="engineNo" name=""> </label>
														</div>
														<div
															style="margin-top: 10px; border-bottom: 1px solid #a3a4a6; display: flex; justify-content: space-between;">
															<h6 style="margin-left: 10px;">Chassis No</h6>
															<label style="margin-right: 10px;" id="chassisNo" name=""></label>
														</div>
														<div
															style="margin-top: 10px; border-bottom: 1px solid #a3a4a6; display: flex; justify-content: space-between;">
															<h6 style="margin-left: 10px;">Registration State</h6>
															<label style="margin-right: 10px;" id="regState" name=""></label>
														</div>
														<div
															style="margin-top: 10px; border-bottom: 1px solid #a3a4a6; display: flex; justify-content: space-between;">
															<h6 style="margin-left: 10px;">Vehicle No</h6>
															<label style="margin-right: 10px;" id="vehicalNo" name=""></label>
														</div>
														<div
															style="margin-top: 10px; border-bottom: 1px solid #a3a4a6; display: flex; justify-content: space-between;">
															<h6 style="margin-left: 10px;">Kilometer Driven</h6>
															<label style="margin-right: 10px;" id="drivenKms" name=""> <span>KM</span></label>
														</div>
													</div>
												</div>
												<div style="margin-top: 20px;">
													<div>
														<label
															style="padding-bottom: 20px; font-size: 36px; font-weight: 500"
															id="brand" name="">Royal Enfield</label><label
															style="font-size: 36px; font-weight: 500; margin-left: 10px"
															id="models" name="">Classic 350</label>
														<h3>
															<span style="color: #0274be">Price:</span> <label
																id="price" name=""></label>
														</h3>
													</div>
													<div
														style="display: flex; line-height: 5px; justify-content: space-around; margin-right: 30px; padding: 5px; align-items: center; border: 1px solid #a3a4a6; border-radius: 7px; margin-top: 20px;">
														<div
															style="border-right: 1px solid #a3a4a6; padding-right: 8%;">
															<h6 style="font-size: 15px; color: #0274be;">Color</h6>
															<label id="colour" name=""></label>

														</div>
														<div
															style="border-right: 1px solid #a3a4a6; padding-right: 8%;">
															<h6 style="font-size: 15px; color: #0274be;">Millage</h6>
															<label id="milliage" name=""></label>

														</div>
														<div
															style="border-right: 1px solid #a3a4a6; padding-right: 8%;">
															<h6 style="font-size: 15px; color: #0274be;">Purchase
																Year</h6>
															<label id="year" name=""></label>

														</div>
													</div>
													<div
														style="margin-top: 40px; box-shadow: 1px 2px 1px rgb(212, 209, 209); max-width: 500px; font-size: 13px">
														<div>
															<h2 style="margin-top: 30px;">Seller Details</h2>
															<ul style="margin-left: 10px">
																<li><label
																	style="display: inline-block; width: 90px;">Name:
																</label><label id="sellername" name=""></label>
																<li><label
																	style="display: inline-block; width: 90px;">Mobile
																		No: </label><label id="phoneNo" name=""></label></li>
																<li><label
																	style="display: inline-block; width: 90px;">Email
																		Id: </label><label id="email" name=""></label></li>
																<li><label
																	style="display: inline-block; width: 90px;">Address:
																</label><label id="location" name=""> </label></li>
															</ul>
														</div>
													</div>
												</div>
											</div>
											<div class="modal-footer">
												<button type="button" class="btn btn-secondary"
													data-bs-dismiss="modal">Close</button>
											</div>
										</div>
									</div>
								</div>
							</tbody>
						</table>
					</div>
				</div>
			</div>
		</main>
	</section>
	<script src="js/adminscript.js"></script>
</body>
</html>