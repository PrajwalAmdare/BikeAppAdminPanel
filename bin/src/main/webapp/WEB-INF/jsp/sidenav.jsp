<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
  <head>
    <meta charset="ISO-8859-1" />
    <title>Sidenav</title>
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
  </head>
  <style>
    @import url("https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap");
    @import url("https://fonts.googleapis.com/css2?family=Alegreya:ital,wght@0,400..900;1,400..900&display=swap");
  </style>
  <body>
    <!-- <section id="sidebar">
		<div class="brandHead">
			<a href="./home" class="brand"><i class="fa-solid fa-motorcycle"
				style="margin-left: 10px;"></i> <span
				style="font-weight: 600; margin-left: 10px">ADMIN</span> </a>
		</div>
		<ul class="side-menu">
			<li><a href="./brand"><i class="fa-regular fa-user icon"
					style="margin-right: 25px; margin-left: 10px; font-size: 20px;"></i>Brand
					Master</a></li>
			<li><a href="./buyers"><i class="fa-solid fa-cart-shopping icon"
					style="margin-right: 25px; margin-left: 10px; font-size: 20px;"></i>Registered
					Buyers</a></li>
			<li><a href="./sellers"><i
					class="fa-solid fa-image-portrait icon"
					style="margin-right: 25px; margin-left: 10px; font-size: 20px;"></i>All
					Sellers</a></li>
			<li><a href="./enquiry"><i class="fa-solid fa-address-card icon"
					style="margin-right: 25px; margin-left: 10px; font-size: 20px;"></i>Enquiry
					for Sale</a></li>
			<li><a href="./registered"><i
					class="fa-solid fa-registered icon"
					style="margin-right: 25px; margin-left: 10px; font-size: 20px;"></i>Bikes
					Registered</a></li>
			<li><a href="./sold"><i class="fa-solid fa-circle-check icon"
					style="margin-right: 25px; margin-left: 10px; font-size: 20px;"></i>Bikes
					Sold</a></li>
			<li><a href="./addbike"><i class="fa-solid fa-plus icon"
					style="margin-right: 25px; margin-left: 10px; font-size: 20px;"></i>Add
					Own Bike</a></li>
			<li><a href="./loancalculator"><i class="fa-solid fa-calculator icon"
					style="margin-right: 25px; margin-left: 10px; font-size: 20px;"></i>Loan
					Calculator</a></li>
		</ul>
	</section> -->
    <aside id="sidebar" class="sidebar">
      <ul class="sidebar-nav" id="sidebar-nav">
        <li class="nav-item">
          <a href="home" class="nav-link" style="display: block">
            <i class="bi bi-house-door" style="color: orange;"></i>
            <span style="font-family: 'Poppins', sans-serif">Dashboard</span>
          </a>
        </li>

        <li class="nav-item">
          <a
            class="nav-link collapsed"
            data-bs-target="#components-nav"
            data-bs-toggle="collapse"
          >
            <div class="d-flex">
              <i class="bi bi-menu-button-wide text-primary"></i>
              <span style="font-family: 'Poppins', sans-serif">Master</span>
            </div>
            <i class="bi bi-chevron-down"></i>
          </a>

          <ul
            id="components-nav"
            class="nav-content collapse"
            data-bs-parent="#sidebar-nav"
          >
            <li>
              <a href="brand">
                <i class="bi bi-circle"></i>
                <span style="font-family: 'Poppins', sans-serif">Brand Master</span>
              </a>
            </li>

            <li>
              <a href="model">
                <i class="bi bi-circle"></i>
                <span style="font-family: 'Poppins', sans-serif">Model Master</span>
              </a>
            </li>
          </ul>
        </li>

        <li class="nav-item">
          <a
            href="buyers"
            class="nav-link collapsed d-flex justify-content-start"
          >
            <i class="bi bi-r-circle" style="color: #ffd700;"></i>
            <span style="font-family: 'Poppins', sans-serif"
              >Registered Users</span
            >
          </a>
        </li>

      <!--   <li class="nav-item">
          <a href="sellers" class="nav-link collapsed d-flex justify-content-start">
            <i class="fa-solid fa-shop" style="color: #32de84;"></i>
            <span style="font-family: 'Poppins', sans-serif">Registered Sellers</span>
          </a>
        </li> -->

       <!--  <li class="nav-item">
          <a
            href="enquiry"
            class="nav-link collapsed d-flex justify-content-start"
          >
            <i class="fa-solid fa-tag" style="color: #66bfbf;"></i>
            <span style="font-family: 'Poppins', sans-serif"
              >Enquiry For Sale</span
            >
          </a>
        </li> -->

        <li class="nav-item">
          <a
            href="registered"
            class="nav-link collapsed d-flex justify-content-start"
          >
            <i class="fa-regular fa-id-card" style="color: #f76b8a;"></i>
            <span style="font-family: 'Poppins', sans-serif"
              >Bikes Registered</span
            >
          </a>
        </li>
        
         <li class="nav-item">
          <a
            href="bikesShownInApp"
            class="nav-link collapsed d-flex justify-content-start"
          >
            <i class="fa-regular fa-id-card" style="color: #f76b8a;"></i>
            <span style="font-family: 'Poppins', sans-serif"
              >Bikes Shown In App</span
            >
          </a>
        </li>

     <!--    <li class="nav-item">
          <a
            href="sold"
            class="nav-link collapsed d-flex justify-content-start"
          >
            <i class="fa-brands fa-sellcast" style="color: #9d53c3;"></i>
            <span style="font-family: 'Poppins', sans-serif">Bikes Sold</span>
          </a>
        </li> -->

        <li class="nav-item">
          <a
            href="addbike"
            class="nav-link collapsed d-flex justify-content-start"
          >
            <i class="fa-regular fa-address-book" style="color: #9f1e49;"></i>
            <span style="font-family: 'Poppins', sans-serif">Add Own Bike</span>
          </a>
        </li>
        
         <li class="nav-item">
          <a
            href="testDriveBooking"
            class="nav-link collapsed d-flex justify-content-start"
          >
            <i class="fa-regular fa-address-book" style="color: #9f1e49;"></i>
            <span style="font-family: 'Poppins', sans-serif">Test Drive Booking List</span>
          </a>
        </li>

        <li class="nav-item">
          <a
            href="loancalculator"
            class="nav-link collapsed d-flex justify-content-start"
          >
            <i class="fa-solid fa-calculator" style="color: #ff0000;"></i>
            <span style="font-family: 'Poppins', sans-serif"
              >Loan Calculator</span
            >
          </a>
        </li>
        
         <li class="nav-item">
          <a
            href="advertisement"
            class="nav-link collapsed d-flex justify-content-start"
          >
            <i class="fa-solid fa-bars-progress" style="color: #ff0000;"></i>
            <span style="font-family: 'Poppins', sans-serif"
              >Manage Adv Image</span
            >
          </a>
        </li>
        
         <li class="nav-item">
          <a
            href="contactNo"
            class="nav-link collapsed d-flex justify-content-start"
          >
            <i class="fa-solid fa-bars-progress" style="color: #ff0000;"></i>
            <span style="font-family: 'Poppins', sans-serif"
              >Add Contact Numbers</span
            >
          </a>
        </li>

        <li class="nav-item">
          <a href="welcome" class="nav-link collapsed d-flex justify-content-start">
            <i class="fa-solid fa-arrow-right-from-bracket" style="color: #002d62;"></i>
            <span style="font-family: 'Poppins', sans-serif">Logout</span>
          </a>
        </li>
        <li class="nav-item">
         <p>Developed by Infosai Software</p>
        </li>
      </ul>
    </aside>
  </body>
</html>
