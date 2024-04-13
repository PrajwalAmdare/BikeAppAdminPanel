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
	
	<script
	src="https://ajax.googleapis.com/ajax/libs/jquery/3.5.1/jquery.min.js"></script>
</head>

<body>
	<jsp:include page="../sidenav.jsp"></jsp:include>
	<section id="content">
		<jsp:include page="../header.jsp"></jsp:include>
		<main>
			<div class="Container">
				<h1
					style="margin-bottom: 30px; text-align: center; font-weight: 600; font-size: 30px">BRAND
					MASTER</h1>
				<div>
				<form id="formid">
					<div class="mastercont2" style="margin-left: 20px">
						<div style="display: flex; flex-direction: column;">
							<label style="font-size: 13px; margin-bottom: 7px">Enter
								Brand</label> <input id="brand" name="brand" type="text" required="required"
								style="padding: 10px; border-radius: 5px; border: 1px solid #bfb8b8">
						</div>
						<div></div>
						<div style="display: flex; flex-direction: column;">
							<label style="font-size: 13px; margin-bottom: 7px">Enter
								Model</label> <input id="model" name="model" type="text" required="required"
								style="padding: 10px; border-radius: 5px; border: 1px solid #bfb8b8">
						</div>
						<div></div>
					</div>
					<div
						style="margin-top: 50px; display: flex; justify-content: center;">
						<button id="saveBtn"
							style="border-radius: 5px; width: 100px; color: #fff; border: none; padding: 10px; background-color: #4c8aed">Save</button>
					</div>
					</form>
				</div>
				<div class='TableContainer'>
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
							<tbody class='tablebody' id="tablebodydata">
								<tr>
									<td >1</td>
									<td></td>
									<td></td>
									<td>
										<a><i class="fa-solid fa-trash"
											style="color: #eb070f; font-size: 18px; margin-top: 20px"></i></a></td>
								</tr>
							</tbody>
						</table>
					</div>
				</div>
				<!-- <div
					style="display: flex; justify-content: center; margin-top: 20px">
					<button
						style="cursor: pointer; background-color: #13d52d; color: #ffffff; border-radius: 5px; padding: 15px; width: 100px; border: none">Update</button>
				</div> -->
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
    <script src="js/master.js"></script>
	
</html>