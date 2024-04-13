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

/* Sidebar CSS */
#sidebar {
	position: fixed;
	max-width: 265px;
	width: 100%;
	/* background: #55d0ff; */
	top: 0;
	left: 0;
	height: 100%;
	overflow-y: auto;
	scrollbar-width: none;
	transition: all .3s ease-in-out;
	z-index: 200;
	/* margin: .7rem; */
	/* border-radius: 8px; */
	background: #0274be;
}

#sidebar.hide {
	max-width: 60px;
}

#sidebar.hide:hover {
	max-width: 260px;
}

#sidebar::-webkit-scrollbar {
	display: none;
}

#sidebar .brandHead {
	height: auto;
	/* box-shadow: 0px 10px 15px -3px rgba(0, 0, 0, 0.1); */
}

#sidebar .brand {
	font-size: 30px;
	display: flex;
	align-items: center;
	height: 64px;
	font-weight: 700;
	color: white;
	position: sticky;
	top: 0;
	left: 0;
	z-index: 100;
	/* background: #55d0ff; */
	transition: all .3s ease;
	padding: 0 6px;
}

/* #sidebar .side-profile {
    width: 50px;
    height: 50px;
    border-radius: 50%;
    margin-top: 10px;
    padding: .2rem;
    box-shadow: 0px 10px 15px -3px rgba(0, 0, 0, 0.1);
}

#sidebar .side-profile img {
    width: 100%;
    height: 100%;
    border-radius: 50%;
}

#sidebar .avatardetails {
    margin-top: 15px;
}

#sidebar .avatardetails h4 {
    font-size: 14px;
}

#sidebar .avatardetails p {
    font-size: 12px;
    color: #a1a0a0;
} */
#sidebar .icon {
	min-width: 48px;
	display: flex;
	justify-content: center;
	align-items: center;
	margin-right: 6px;
	/* color: #3c3c3c;
    font-size: 17px; */
}

#sidebar .icon-right {
	margin-left: auto;
	transition: all .3s ease;
}

#sidebar .side-menu {
	/* margin: 36px 0; */
	padding: 0 20px;
	transition: all .3s ease;
}

#sidebar.hide .side-menu {
	padding: 0 6px;
}

#sidebar .side-menu a {
	display: flex;
	align-items: center;
	font-size: 16px;
	color: white;
	padding: 3px 16px 15px 5px;
	transition: all .3s ease;
	border-radius: 10px;
	margin: 10px 0;
}

#sidebar .side-menu>li>a:hover {
	background: #13d52d;
	color: white;
	padding: 10px;
}

/* #sidebar .side-menu>li>a.active .icon-right {
    transform: rotateZ(180deg);
} */
#sidebar .side-menu>li>a.active, #sidebar .side-menu>li>a.active:hover {
	background-color: #f15240;
	background: #61ce70;
	color: black;
}

#sidebar .side-dropdown {
	padding-left: 48px;
	max-height: 0;
	overflow-y: hidden;
	transition: all .15s ease;
}

#sidebar .side-dropdown.show {
	max-height: 1200px;
	/* transition: all 2s ease-in-out; */
}

#sidebar .side-dropdown a:hover {
	/* color: #f15240; */
	color: rgb(60, 60, 60);
}

/* Navbar CSS */
#content {
	position: relative;
	width: calc(100% - 265px);
	left: 265px;
	transition: all .3s ease;
}

#sidebar.hide+#content {
	width: calc(100% - 60px);
	left: 60px;
}

.navcont {
	height: 64px;
	padding: 0 20px;
	display: flex;
	align-items: center;
	grid-gap: 28px;
	position: sticky;
	top: 0;
	left: 0;
	z-index: 100;
	transition: .3s ease-in;
	background: #0274be;
	color: white;
}

.navcont.scrolled {
	/* box-shadow: 5px 5px 10px #b5b5b5,
        -5px -5px 10px #ffffff; */
	box-shadow: 0px 6px 15px -3px rgba(0, 0, 0, 0.1);
	z-index: 100;
	background-color: #0274be;
}

.navcont .toggle-sidebar {
	font-size: 18px;
	cursor: pointer;
	color: #3c3c3c;
	margin-left: 15px;
}

.navcont .subnav {
	max-width: 500px;
	width: 100%;
	margin-right: auto;
}

.navcont .subnav ul li {
	display: inline-block;
	position: relative;
}

.navcont .subnav ul li a {
	display: block;
	padding: 10px 15px;
	/* color: #000000; */
	text-align: center;
	font-size: 22px;
	font-weight: 700;
}

.navcont .subnav ul li ul.dropdown li {
	display: block;
}

.navcont .subnav ul li ul.dropdown {
	width: 100%;
	background: #ffffff;
	box-shadow: 4px 4px 16px rgba(0, 0, 0, 0.1);
	border-radius: 10px;
	position: absolute;
	z-index: 999;
	display: none;
	transition: all .8s ease;
}

.navcont .subnav ul li:hover ul.dropdown {
	display: block;
}

.navcont .message {
	position: relative;
	cursor: pointer;
	padding: 1px;
}

.navcont .message .nav-link .icon {
	font-size: 18px;
	color: rgb(74, 74, 74);
}

.navcont .message .nav-link .badge {
	position: absolute;
	top: -8px;
	right: -8px;
	width: 18px;
	height: 18px;
	border-radius: 50%;
	/* border: 2px solid #fff; */
	background: rgb(72, 0, 255);
	display: flex;
	justify-content: center;
	align-items: center;
	color: white;
	font-size: 11px;
	font-weight: 700;
	box-shadow: 5px 5px 10px #b5b5b5, -5px -5px 10px #ffffff;
}

.navcont .searchbox {
	width: 250px;
	display: flex;
	/* box-shadow: 5px 5px 10px #b5b5b5,
        -5px -5px 10px #ffffff; */
	padding: 5px 2px;
	justify-content: space-between;
	align-items: center;
	/* border-radius: 10px; */
	background: none;
	border-bottom: 1px solid #3c3c3c;
}

.navcont .searchbox .searchbar {
	border: none;
	margin-left: 5px;
	outline: none;
	background: none;
}

.navcont .searchbox .searchbar::placeholder {
	color: #b5b5b5;
}

.navcont .message .msg-link {
	position: absolute;
	top: calc(100% + 10px);
	right: 0;
	background: #1775F1;
	padding: 10px 0;
	box-shadow: 4px 4px 16px rgba(0, 0, 0, 0.1);
	border-radius: 10px;
	width: 300px;
	height: 170px;
	opacity: 0;
	pointer-events: none;
	transition: all .8s ease;
	overflow-y: scroll;
}

.navcont .message .msg-link::-webkit-scrollbar {
	width: 12px;
}

.navcont .message .msg-link::-webkit-scrollbar-track {
	background: rgb(255, 255, 255);
}

.navcont .message .msg-link::-webkit-scrollbar-thumb {
	background-color: rgb(229, 229, 232);
	/* color of the scroll thumb */
	border-radius: 20px;
	/* roundness of the scroll thumb */
	border: 3px solid white;
}

.navcont .message .msg-link .message-title {
	font-size: 13px;
	color: #fff;
	padding-left: 9px;
	padding-bottom: 9px;
	border-bottom: 1px solid rgb(255, 255, 255);
}

.navcont .message .msg-link .message-text {
	display: grid;
	grid-template-columns: 1fr 3fr 1fr;
	justify-items: center;
	border-bottom: 1px solid rgb(255, 255, 255);
}

.navcont .message .msg-link.show {
	opacity: 1;
	pointer-events: visible;
	top: 100%;
}

.navcont .message .msg-link a {
	padding: 10px 16px;
	display: flex;
	grid-gap: 10px;
	font-size: 14px;
	color: #000;
	align-items: center;
	transition: all .8s ease;
}

.navcont .message .msg-link a:hover {
	background: #F1F0F6;
}

.navcont .profile {
	position: relative;
}

.navcont .profile .profimg {
	width: 36px;
	height: 36px;
	border-radius: 50%;
	object-fit: cover;
	cursor: pointer;
}

.navcont .profile .profile-link {
	position: absolute;
	top: calc(100% + 10px);
	right: 0;
	background: #fff;
	padding: 10px 0;
	box-shadow: 4px 4px 16px rgba(0, 0, 0, 0.1);
	border-radius: 10px;
	width: 200px;
	opacity: 0;
	pointer-events: none;
	transition: all .8s ease;
}

.navcont .profile .profile-link.show {
	opacity: 1;
	pointer-events: visible;
	top: 100%;
}

.navcont .profile .profile-link a {
	padding: 10px 16px;
	display: flex;
	grid-gap: 25px;
	font-size: 14px;
	color: #000;
	align-items: center;
	transition: all .8s ease;
}

.navcont .profile .profile-link a:hover {
	background: #F1F0F6;
}

@media screen and (max-width:768px) {
	#content {
		position: relative;
		width: calc(100% - 60px);
		transition: all .3s ease;
	}
	.navcont .nav-link {
		display: none;
	}
	.navcont .searchbox {
		display: none;
	}
	.mainCont .info-box {
		display: grid;
		grid-template-columns: 1fr;
		justify-content: center;
		align-items: center;
	}
	.mainCont .info-box2 {
		display: grid;
		grid-template-columns: 1fr;
		justify-content: center;
		align-items: center;
	}
	.navcont .subnav ul li a {
		display: none;
	}
	.tablestyle {
		width: 100%;
		overflow-y: scroll;
	}
}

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
											<img src="" alt="220 Image"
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
															<img src="" id="bike1imagePreview" name=""
																alt="Big Image" class="prevImage"
																style="width: 400px; height: 200px; margin-left: 40px" />
														</div>
														<div
															style="display: flex; flex-wrap: wrap; gap: 10px; margin-top: 20px;"
															class="thumbnails">
															<div
																style="box-shadow: 1px 2px 1px rgb(212, 209, 209); border-radius: 7px;"
																class="thumbnail" onclick="changeImage('', this)">
																<img src="" id="bike1imagePreview" name="" alt="3501"
																	style="padding: 5px;">
															</div>
															<div
																style="box-shadow: 1px 2px 1px rgb(212, 209, 209); border-radius: 7px;"
																class="thumbnail" onclick="changeImage('', this)">
																<img src="" id="bike2imagePreview" name="" alt="3502"
																	style="padding: 5px;">
															</div>
															<div
																style="box-shadow: 1px 2px 1px rgb(212, 209, 209); border-radius: 7px;"
																class="thumbnail" onclick="changeImage('', this)">
																<img src="" id="bike3imagePreview" name="" alt="3501"
																	style="padding: 5px;">
															</div>
															<div
																style="box-shadow: 1px 2px 1px rgb(212, 209, 209); border-radius: 7px;"
																class="thumbnail" onclick="changeImage('', this)">
																<img src="" id="bike4imagePreview" name="" alt="3502"
																	style="padding: 5px;">
															</div>
														</div>
													</div>

													<div style="margin-top: 30px; margin-left: 25px;">
														<div
															style="border-bottom: 1px solid #a3a4a6; display: flex; justify-content: space-between;">
															<h6 style="margin-left: 10px;">Engine No</h6>
															<label style="margin-right: 10px;" id="engineNo" name=""></label>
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
															<label style="margin-right: 10px;" id="drivenKms" name=""></label>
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
														style="margin-top: 40px; box-shadow: 1px 2px 1px rgb(212, 209, 209); max-width: 100%; font-size: 13px">
														<div>
															<h2 style="margin-top: 30px;">Seller Details</h2>
															<ul>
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
</body>
<script>
	// Sidebar DropDown

	const sidebar = document.getElementById("sidebar")


	sidebar.addEventListener('mouseleave', function () {
	  if (this.classList.contains('hide')) {
	    allDropDown.forEach(item => {
	      const a = item.parentElement.querySelector('a:first-child');
	      a.classList.remove('active')
	      item.classList.remove('show')
	    })
	  }
	})


	const profile = document.querySelector('.navcont .profile');
	const imgProf = profile.querySelector('.profimg')
	const dropdownProfile = profile.querySelector('.profile-link')

	imgProf.addEventListener('click', function (e) {
	  e.stopPropagation(); // Prevent the click event from propagating to the window
	  dropdownProfile.classList.toggle('show');
	  // Hide the message dropdown if it's open
	  const message = document.querySelector('.navcont .message');
	  const dropdownMsg = message.querySelector('.msg-link');
	  if (dropdownMsg.classList.contains('show')) {
	    dropdownMsg.classList.remove('show');
	  }
	});



	// Sidebar Collaspse
	const toggleSidebar = document.querySelector('.navcont .toggle-sidebar');

	toggleSidebar.addEventListener('click', function () {
	  sidebar.classList.toggle('hide')
	})



	// tabs switch toggle

	const allLinks = document.querySelectorAll(".tabs a")

	allLinks.forEach((elem) => {
	  elem.addEventListener("click", function () {
	    const hrefLinkClick = elem.href;

	    allLinks.forEach((link) => {
	      if (link.href == hrefLinkClick) {
	        link.classList.add("active")
	      } else {
	        link.classList.remove("active")
	      }
	    })
	  })
	})


	// Scroll navbar box shadow
	var navbar = document.querySelector('.navcont');

	// Function to toggle the 'scrolled' class based on scroll position
	function toggleNavbarShadow() {
	  if (window.scrollY > 0) {
	    navbar.classList.add('scrolled');
	  } else {
	    navbar.classList.remove('scrolled');
	  }
	}

	// Add scroll event listener to window
	window.addEventListener('scroll', toggleNavbarShadow);

	// Initial check in case the page is already scrolled when loaded
	toggleNavbarShadow();




	// view image from image upload

	const dropArea = document.getElementById("drop-area");
	const inputFile = document.getElementById("input-file");
	const imgView = document.getElementById("img-view");


	inputFile.addEventListener("change", uploadImage);

	function uploadImage(){
	  let imgLink = URL.createObjectURL(inputFile.files[0]);
	  imgView.style.backgroundImage = `url(${imgLink})`
	  imgView.textContent = "";
	  imgView.style.border = 0
	}

	dropArea.addEventListener("dragover", function(e){
	  e.preventDefault()
	})

	dropArea.addEventListener("drop", function(e){
	  e.preventDefault()
	  inputFile.files = e.dataTransfer.files;
	  uploadImage()
	})
	
	
	function changeImage(newImageSrc, selectedThumbnail) {
	  var galleryId = selectedThumbnail.closest('.image-gallery').id;
	  var bigImage = document.getElementById(galleryId).querySelector('.big-image img');
	  bigImage.src = newImageSrc;

	  var thumbnails = document.getElementById(galleryId).querySelectorAll('.thumbnail');
	  thumbnails.forEach(function(thumbnail) {
	    thumbnail.classList.remove('selected');
	  });

	  selectedThumbnail.classList.add('selected');
	}

	</script>
</html>