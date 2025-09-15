<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css" rel="stylesheet"
        integrity="sha384-rbsA2VBKQhggwzxH7pPCaAqO46MgnOM80zW1RWuH61DGLwZJEdK2Kadq2F9CUG65" crossorigin="anonymous">
    <link rel="stylesheet" href="style.css">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css" rel="stylesheet">

    <!-- flat flatpickr -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/flatpickr/dist/flatpickr.min.css">
    <script src="https://cdn.jsdelivr.net/npm/flatpickr"></script>
    
    <!-- font awesome -->
    <script src="https://kit.fontawesome.com/ae73087723.js" crossorigin="anonymous"></script>

    <title>Right Choice Bike Bazar</title>
    <style>
    @import url('https://fonts.googleapis.com/css2?family=Poppins:ital,wght@0,100;0,200;0,300;0,400;0,500;0,600;0,700;0,800;0,900;1,100;1,200;1,300;1,400;1,500;1,600;1,700;1,800;1,900&display=swap');

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body,
html {
    font-family: 'Poppins', sans-serif;
    overflow-x: hidden;
}

.navbar-custom {
    background-color: white;
}

.nav-link {
    color: black !important;
    font-size: 13px;
    letter-spacing: 1px;
    font-weight: 500;
}

.nav-link:hover {
    color: blue !important;
}

.navbar-toggler {
    border: none;
    font-size: 1.5rem;
    color: black;
}

.navbar-toggler:focus {
    box-shadow: none;
}

.btn-custom {
    background-color: white;
    padding: 5px 10px;
    border-radius: 3px;
    transition: all 0.3s ease;
}



/* navlink when active */
.custom-nav-link {
    color: gray !important;
}

.custom-nav-link.active {
    color: #0d6efd !important;
    font-weight: bold;
}


.dropdown-toggle::after {
    display: none !important;
}

.dropdown-menu {
    width: 200px !important;
}

.dropdown-menu li .dropdown-item {
    padding: 10px 20px;
}



/* cards css */

.cards {
    width: 100%;
    height: max-content;
    box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
    border-radius: 7px;
    padding: 15px;
    display: flex;
    flex-direction: column;
    gap: 15px;
    margin-top: 20px;
    margin-bottom: 10px;
}

.cards-content {
    display: flex;
    flex-direction: row;
    justify-content: space-between;
}

.desc {
    width: 100%;
    height: 30px;
    display: flex;
    gap: 10px;
    padding-left: 5px;
    font-weight: 600;
    color: grey;
    font-size: 15px;
}

.btn-div {
    display: flex;
    justify-content: space-between;
    align-items: center;
    width: 100%;
    height: max-content;
    padding: 0 10px;
}

.bulletPts {
    width: 20px;
    height: 20px;
}


.card-img-top {
    height: 400px;
    /* Adjust as needed */
    object-fit: cover;
    width: 100%;
}




/* card section */

* {
    box-sizing: border-box;
}

body {
    
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
}
.container{
    margin-top: 50px;
}

.card-container {
display: grid;
grid-template-columns: repeat(4, 1fr);
gap: 10px;
}
.card {
    width: 300px;
    min-height: 450px;
    background-color: #f9f9f9;
    border-radius: 10px;
    box-shadow: 0 1px 3px rgba(0, 0, 0.4, 0.4);
    overflow: hidden;
    margin: 0px;
    margin-top: 20px;
    margin-left: 30px;
    margin-bottom: 20px;
    padding: 14px;
    position: relative;
}

.card img {
    width: 100%;
    height: 160px;
    object-fit: cover;
    display: block;
    margin-top: 10px;
}

.image-wrapper {
    position: relative;
    text-align: end;
}

.heart-icon {
    font-size: 24px;
    background-color: none;
    color: rgb(174, 174, 174);
    cursor: pointer;
    transition: color 0.3s ease;
}

.heart-icon:hover {
    color: red;
}

.card-content {
    padding: 15px 0px;
}

.card-title {
    font-size: 20px;
    font-weight: 600;
    margin: 0;
}

.card-sub-title {
    font-size: 14px;
    color: #777;
    margin: 0;
    text-transform: uppercase;
    margin-top: 5px;
    line-height: 22px;
}

.card-details {
    display: flex;
    margin-top: 10px;
    gap: 10px;
}

.card-details p {
    margin: 0;
    border: 1px solid #ccc;
    padding: 0px 5px;
    cursor: pointer;
}

.price-location {
    display: flex;
    justify-content: space-between;
    margin-top: 12px;

}

.price-details {
    display: flex;
    align-items: center;
    gap: 10px;
    justify-content: center;
}

.price-details p {
    margin: 0;
    text-transform: uppercase;
    cursor: pointer;
}

/* box appearwhen click */

.contact-box {
    display: none;
    background: #fff;
    border: 1px solid #ccc;
    position: absolute;
    width: 60%;
    bottom: 15%;
    right: 12px;
    border-radius: 8px;
    padding: 12px;
    margin-top: 15px;
    box-shadow: 0px 4px 10px rgba(0, 0, 0, 0.1);
}

.contact-box p {
    margin: 8px 0;
    font-weight: 600;
    color: #777;
}


.contact-box-test {
    display: none;
    background: #fff;
    border: 1px solid #ccc;
    position: absolute;
    width: 60%;
    bottom: 15%;
    left: 12px;
    border-radius: 8px;
    padding: 12px;
    margin-top: 15px;
    box-shadow: 0px 4px 10px rgba(0, 0, 0, 0.1);
}

.contact-box-test p {
    margin: 8px 0;
    font-weight: 600;
    color: #777;
}

/* filter */
/* Small floating button */
.filter-btn {
    position: fixed;
    top: 80px; 
    right: 5px;
    background: rgb(0, 0, 125);
    color: #fff;
    border: none;
    width: 45px;
    height: 45px;
    border-radius: 50%;
    cursor: pointer;
    z-index: 1000;
    display: flex;
    justify-content: center;
    align-items: center;
    box-shadow: 0 4px 8px rgba(0,0,0,0.3);
}

.filter-btn i {
    font-size: 18px;
}

/* Sidebar */
.filter-sidebar {
    position: fixed;
    top: 0;
    right: -300px; 
    overflow-y: auto;
    width: 300px;
    height: 100%;
    background: #fff;
    border-left: 1px solid #ccc;
    box-shadow: -3px 0 8px rgba(0,0,0,0.2);
    transition: right 0.3s ease-in-out;
    z-index: 1100;
    padding: 20px;
}

.filter-sidebar.active {
    right: 0;
}

.filter-header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 15px;
}

.filter-header h5 {
    margin: 0;
    font-weight: 600;
}

.filter-header .close-btn {
    font-size: 24px;
    cursor: pointer;
}

.filter-body p{
    font-weight: 600;
    margin-top: 20px;
}
.apply-filter-btn {
    background: rgb(0, 0, 125);
    color: white;
    border: none;
    padding: 10px 20px;
    border-radius: 6px;
    margin-top: 20px;
    font-weight: 600;
    cursor: pointer;
    
}

.apply-filter-btn:hover {
    background: rgb(20, 20, 160);
}


/* Filter box wrapper */
.filter-box {
  width: 220px;
  margin: 15px 0;
}

/* Dropdown button */
.dropdown-btn {
  width: 100%;
  padding: 10px;
  font-size: 16px;
  font-weight: 600;
  text-align: left;
  background: #fff;
  border: 1px solid #ccc;
  border-radius: 6px;
  cursor: pointer;
  display: flex;
  justify-content: space-between;
  align-items: center;
}

/* Dropdown content (hidden by default) */
.dropdown-content {
  display: none;
  position: absolute;
  width: 220px;
  max-height: 150px; /* fixed height */
  overflow-y: auto;  /* scrollbar if too long */
  margin-top: 5px;
  background: #fff;
  border: 1px solid #ccc;
  border-radius: 6px;
  padding-left: 10px;
  z-index: 10;
  box-shadow: 0px 4px 8px rgba(0,0,0,0.1);
}

/* Checkbox list */
.dropdown-content label {
    margin-top: 2px;
  font-size: 14px;
  display: block;
  line-height: 0.5;
  cursor: pointer;
}

/* Show dropdown when active */
.dropdown.show .dropdown-content {
  display: block;
}
    
    </style>
</head>

<body>
    <nav class="navbar navbar-expand-md navbar-dark navbar-custom fixed-top shadow-sm">
        <div class="container-fluid px-4">
            <a class="navbar-brand" href="#">
                <img src="./assets/logo.png" alt="Logo" width="80">
            </a>

            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span>
                    <img src="./assets/menu.png" alt="menu_icon" class="img-fluid" width="30" height="30">
                </span> <!-- Bootstrap Icons used -->
            </button>

            <div class="collapse navbar-collapse justify-content-center" id="navbarNav">
                <ul class="navbar-nav mb-2 mb-md-0">
                    <li class="nav-item">
                        <a class="nav-link custom-nav-link active" aria-current="page" href="#home">HOME</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link custom-nav-link" href="#butbike">BUY BIKE</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link custom-nav-link" href="#sellbike">SELL BIKE</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link custom-nav-link" href="#loan">LOAN</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link custom-nav-link" href="#contact">CONTACT</a>
                    </li>
                </ul>
            </div>

            <div class="d-none d-md-flex gap-3">
                <a href="#" class="btn btn-custom">
                    <img src="./assets/location.png" alt="" width="20" height="20" class="img-fluid">
                    <span class="ms-2">Nagpur</span>
                </a>
                <div class="nav-item dropdown d-flex align-items-center gap-2">
                    <a href="#" class="nav-link dropdown-toggle" data-bs-toggle="dropdown" aria-expanded="false">
                        <img src="./assets/profile.png" alt="" width="20" height="20" class="img-fluid">
                    </a>
                    <ul class="dropdown-menu dropdown-menu-end">
                        <li>
                            <a class="dropdown-item" href="#">
                                <img src="./assets/prof.png" alt="" width="15" height="15" class="img-fluid">
                                <span class="ms-2">My Profile</span>
                            </a>
                        </li>
                        <li>
                            <a class="dropdown-item" href="#">
                                <img src="./assets/favourite.png" alt="" width="15" height="15" class="img-fluid">
                                <span class="ms-2">Favourites</span>
                            </a>
                        </li>
                        <li>
                            <a class="dropdown-item" href="#">
                                <img src="./assets/comment.png" alt="" width="15" height="15" class="img-fluid">
                                <span class="ms-2">My Bikes</span>
                            </a>
                        </li>
                        <li>
                            <a class="dropdown-item" href="#">
                                <img src="./assets/support.png" alt="" width="15" height="15" class="img-fluid">
                                <span class="ms-2">Help & Support</span>
                            </a>
                        </li>
                        <li>
                            <a class="dropdown-item" href="#">
                                <img src="./assets/logout.png" alt="" width="15" height="15" class="img-fluid">
                                <span class="ms-2">Logout</span>
                            </a>
                        </li>
                        <li>
                            <a class="dropdown-item" href="#">
                                <img src="./assets/moon.png" alt="" width="15" height="15" class="img-fluid">
                                <span class="ms-2">Dark Mode</span>
                            </a>
                        </li>
                    </ul>
                </div>
            </div>
        </div>
    </nav>

    <!-- card section start -->
     <div class="container">
     </div>
     <div class="card-container">
        <!-- Filter Button -->
        <div class="filter-btn" onclick="toggleFilterSidebar()">
            <i class="fa-solid fa-sliders"></i> Filter
        </div>


        <!-- card1 -->

        <div class="card">
        <div class="image-wrapper">
            <i class="fa-solid fa-heart heart-icon"></i>
        </div>
        <div>
            <img src="assets/banner1.jpg" alt="Bike" />
        </div>

        <div style="height: 1px; width: 100%; background-color: #a9a9a9; margin-top: 20px;"></div>

        <div class="card-content">
            <div>
                <p class="card-title">2013 Bajaj Pulsar 150</p>
                <p class="card-sub-title">6 Month Warranty | 1 Service Free for 8 months</p>
            </div>

            <div class="card-details">
                <p>45000 km</p>
                <p>Petrol</p>
                <p>1st owner</p>
            </div>

            <div class="price-location">
                <div class="price-details">
                    <p style="color: #ff8c00; font-weight: 700; font-size: 18px;">&#8377; 35000</p>
                    <p style="font-weight: 700; text-decoration: underline;">Check EMI</p>
                </div>
                <div class="price-details">
                    <img src="assets/maps.png" alt="Location" style="width: 16px; height: 16px; margin: 0;" />
                    <p style="color:#777; font-size: 14px;">Nagpur</p>
                </div>
            </div>

            <div class="card-actions"
                style="margin-top: 20px; display: flex; justify-content: space-between; align-items: center;">
                <button class="book-btn"
                    style="padding: 10px 15px; background-color: rgb(0, 0, 125); color: white; border: none; border-radius: 5px; cursor: pointer; font-weight: 600;">Book
                    Test Drive</button>
                <button class="contact-btn"
                    style="padding: 10px 15px; background-color: rgb(0, 0, 125); color: white; border: none; border-radius: 5px; cursor: pointer; font-weight: 600;">Contact
                    Us</button>
            </div>

            <!-- box 1 model -->

            <div class="contact-box" id="contactBox">
                <p>Contact Us</p>
                <div style="display: flex; align-items: center; gap: 10px;">
                    <img src="assets/telephone2.png" alt="" style="width: 16px; height: 16px; margin: 0;">
                    <p style="font-size: 14px; font-weight: 400;">9876543210</p>
                </div>
                <div style="display: flex; align-items: center; gap: 10px;">
                    <img src="assets/telephone2.png" alt="" style="width: 16px; height: 16px; margin: 0;">
                    <p style="font-size: 14px; font-weight: 400;">9876543210</p>
                </div>
                <div style="display: flex; align-items: center; gap: 10px;">
                    <img src="assets/telephone2.png" alt="" style="width: 16px; height: 16px; margin: 0;">
                    <p style="font-size: 14px; font-weight: 400;">9876543210</p>
                </div>

                <div id="closeBox" style="text-align: end; cursor: pointer;">
                    <p style="color: blue;">Close</p>
                </div>
            </div>


            <!-- box 2 model -->

            <div class="contact-box-test" id="contactTest">
                <p>Test Drive</p>
                <input type="number" name="" id="" style="width: 100%; padding: 8px; margin: 8px 0; border: 1px solid #ccc; border-radius: 4px;" placeholder="Enter mobile no">

                <div style="display: flex; justify-content: end; margin-top: 12px; gap: 12px;">
                    <p id="cancelTest"  style="margin: 0; font-weight: 400; cursor: pointer; text-transform: uppercase; font-size:14px">Cancel</p>
                    <p style="margin: 0; font-weight: 400; cursor: pointer; text-transform: uppercase; font-size:14px">Ok</p>
                </div>
            </div>

        </div>
    </div>
    <!-- card2 -->
     <div class="card">
        <div class="image-wrapper">
            <i class="fa-solid fa-heart heart-icon"></i>
        </div>
        <div>
            <img src="assets/banner1.jpg" alt="Bike" />
        </div>

        <div style="height: 1px; width: 100%; background-color: #a9a9a9; margin-top: 20px;"></div>

        <div class="card-content">
            <div>
                <p class="card-title">2013 Bajaj Pulsar 150</p>
                <p class="card-sub-title">6 Month Warranty | 1 Service Free for 8 months</p>
            </div>

            <div class="card-details">
                <p>45000 km</p>
                <p>Petrol</p>
                <p>1st owner</p>
            </div>

            <div class="price-location">
                <div class="price-details">
                    <p style="color: #ff8c00; font-weight: 700; font-size: 18px;">&#8377; 35000</p>
                    <p style="font-weight: 700; text-decoration: underline;">Check EMI</p>
                </div>
                <div class="price-details">
                    <img src="assets/maps.png" alt="Location" style="width: 16px; height: 16px; margin: 0;" />
                    <p style="color:#777; font-size: 14px;">Nagpur</p>
                </div>
            </div>

            <div class="card-actions"
                style="margin-top: 20px; display: flex; justify-content: space-between; align-items: center;">
                <button class="book-btn"
                    style="padding: 10px 15px; background-color: rgb(0, 0, 125); color: white; border: none; border-radius: 5px; cursor: pointer; font-weight: 600;">Book
                    Test Drive</button>
                <button class="contact-btn"
                    style="padding: 10px 15px; background-color: rgb(0, 0, 125); color: white; border: none; border-radius: 5px; cursor: pointer; font-weight: 600;">Contact
                    Us</button>
            </div>

            <!-- box 1 model -->

            <div class="contact-box" id="contactBox">
                <p>Contact Us</p>
                <div style="display: flex; align-items: center; gap: 10px;">
                    <img src="assets/telephone2.png" alt="" style="width: 16px; height: 16px; margin: 0;">
                    <p style="font-size: 14px; font-weight: 400;">9876543210</p>
                </div>
                <div style="display: flex; align-items: center; gap: 10px;">
                    <img src="assets/telephone2.png" alt="" style="width: 16px; height: 16px; margin: 0;">
                    <p style="font-size: 14px; font-weight: 400;">9876543210</p>
                </div>
                <div style="display: flex; align-items: center; gap: 10px;">
                    <img src="assets/telephone2.png" alt="" style="width: 16px; height: 16px; margin: 0;">
                    <p style="font-size: 14px; font-weight: 400;">9876543210</p>
                </div>

                <div id="closeBox" style="text-align: end; cursor: pointer;">
                    <p style="color: blue;">Close</p>
                </div>
            </div>


            <!-- box 2 model -->

            <div class="contact-box-test" id="contactTest">
                <p>Test Drive</p>
                <input type="number" name="" id="" style="width: 100%; padding: 8px; margin: 8px 0; border: 1px solid #ccc; border-radius: 4px;" placeholder="Enter mobile no">

                <div style="display: flex; justify-content: end; margin-top: 12px; gap: 12px;">
                    <p id="cancelTest"  style="margin: 0; font-weight: 400; cursor: pointer; text-transform: uppercase; font-size:14px">Cancel</p>
                    <p style="margin: 0; font-weight: 400; cursor: pointer; text-transform: uppercase; font-size:14px">Ok</p>
                </div>
            </div>

        </div>
    </div>

    <!--  card3-->
       <div class="card">
        <div class="image-wrapper">
            <i class="fa-solid fa-heart heart-icon"></i>
        </div>
        <div>
            <img src="assets/banner1.jpg" alt="Bike" />
        </div>

        <div style="height: 1px; width: 100%; background-color: #a9a9a9; margin-top: 20px;"></div>

        <div class="card-content">
            <div>
                <p class="card-title">2013 Bajaj Pulsar 150</p>
                <p class="card-sub-title">6 Month Warranty | 1 Service Free for 8 months</p>
            </div>

            <div class="card-details">
                <p>45000 km</p>
                <p>Petrol</p>
                <p>1st owner</p>
            </div>

            <div class="price-location">
                <div class="price-details">
                    <p style="color: #ff8c00; font-weight: 700; font-size: 18px;">&#8377; 35000</p>
                    <p style="font-weight: 700; text-decoration: underline;">Check EMI</p>
                </div>
                <div class="price-details">
                    <img src="assets/maps.png" alt="Location" style="width: 16px; height: 16px; margin: 0;" />
                    <p style="color:#777; font-size: 14px;">Nagpur</p>
                </div>
            </div>

            <div class="card-actions"
                style="margin-top: 20px; display: flex; justify-content: space-between; align-items: center;">
                <button class="book-btn"
                    style="padding: 10px 15px; background-color: rgb(0, 0, 125); color: white; border: none; border-radius: 5px; cursor: pointer; font-weight: 600;">Book
                    Test Drive</button>
                <button class="contact-btn"
                    style="padding: 10px 15px; background-color: rgb(0, 0, 125); color: white; border: none; border-radius: 5px; cursor: pointer; font-weight: 600;">Contact
                    Us</button>
            </div>

            <!-- box 1 model -->

            <div class="contact-box" id="contactBox">
                <p>Contact Us</p>
                <div style="display: flex; align-items: center; gap: 10px;">
                    <img src="assets/telephone2.png" alt="" style="width: 16px; height: 16px; margin: 0;">
                    <p style="font-size: 14px; font-weight: 400;">9876543210</p>
                </div>
                <div style="display: flex; align-items: center; gap: 10px;">
                    <img src="assets/telephone2.png" alt="" style="width: 16px; height: 16px; margin: 0;">
                    <p style="font-size: 14px; font-weight: 400;">9876543210</p>
                </div>
                <div style="display: flex; align-items: center; gap: 10px;">
                    <img src="assets/telephone2.png" alt="" style="width: 16px; height: 16px; margin: 0;">
                    <p style="font-size: 14px; font-weight: 400;">9876543210</p>
                </div>

                <div id="closeBox" style="text-align: end; cursor: pointer;">
                    <p style="color: blue;">Close</p>
                </div>
            </div>


            <!-- box 2 model -->

            <div class="contact-box-test" id="contactTest">
                <p>Test Drive</p>
                <input type="number" name="" id="" style="width: 100%; padding: 8px; margin: 8px 0; border: 1px solid #ccc; border-radius: 4px;" placeholder="Enter mobile no">

                <div style="display: flex; justify-content: end; margin-top: 12px; gap: 12px;">
                    <p id="cancelTest"  style="margin: 0; font-weight: 400; cursor: pointer; text-transform: uppercase; font-size:14px">Cancel</p>
                    <p style="margin: 0; font-weight: 400; cursor: pointer; text-transform: uppercase; font-size:14px">Ok</p>
                </div>
            </div>

        </div>
    </div>

    <!-- card4 -->
    <div class="card">
        <div class="image-wrapper">
            <i class="fa-solid fa-heart heart-icon"></i>
        </div>
        <div>
            <img src="assets/banner1.jpg" alt="Bike" />
        </div>

        <div style="height: 1px; width: 100%; background-color: #a9a9a9; margin-top: 20px;"></div>

        <div class="card-content">
            <div>
                <p class="card-title">2013 Bajaj Pulsar 150</p>
                <p class="card-sub-title">6 Month Warranty | 1 Service Free for 8 months</p>
            </div>

            <div class="card-details">
                <p>45000 km</p>
                <p>Petrol</p>
                <p>1st owner</p>
            </div>

            <div class="price-location">
                <div class="price-details">
                    <p style="color: #ff8c00; font-weight: 700; font-size: 18px;">&#8377; 35000</p>
                    <p style="font-weight: 700; text-decoration: underline;">Check EMI</p>
                </div>
                <div class="price-details">
                    <img src="assets/maps.png" alt="Location" style="width: 16px; height: 16px; margin: 0;" />
                    <p style="color:#777; font-size: 14px;">Nagpur</p>
                </div>
            </div>

            <div class="card-actions"
                style="margin-top: 20px; display: flex; justify-content: space-between; align-items: center;">
                <button class="book-btn"
                    style="padding: 10px 15px; background-color: rgb(0, 0, 125); color: white; border: none; border-radius: 5px; cursor: pointer; font-weight: 600;">Book
                    Test Drive</button>
                <button class="contact-btn"
                    style="padding: 10px 15px; background-color: rgb(0, 0, 125); color: white; border: none; border-radius: 5px; cursor: pointer; font-weight: 600;">Contact
                    Us</button>
            </div>

            <!-- box 1 model -->

            <div class="contact-box" id="contactBox">
                <p>Contact Us</p>
                <div style="display: flex; align-items: center; gap: 10px;">
                    <img src="assets/telephone2.png" alt="" style="width: 16px; height: 16px; margin: 0;">
                    <p style="font-size: 14px; font-weight: 400;">9876543210</p>
                </div>
                <div style="display: flex; align-items: center; gap: 10px;">
                    <img src="assets/telephone2.png" alt="" style="width: 16px; height: 16px; margin: 0;">
                    <p style="font-size: 14px; font-weight: 400;">9876543210</p>
                </div>
                <div style="display: flex; align-items: center; gap: 10px;">
                    <img src="assets/telephone2.png" alt="" style="width: 16px; height: 16px; margin: 0;">
                    <p style="font-size: 14px; font-weight: 400;">9876543210</p>
                </div>

                <div id="closeBox" style="text-align: end; cursor: pointer;">
                    <p style="color: blue;">Close</p>
                </div>
            </div>


            <!-- box 2 model -->

            <div class="contact-box-test" id="contactTest">
                <p>Test Drive</p>
                <input type="number" name="" id="" style="width: 100%; padding: 8px; margin: 8px 0; border: 1px solid #ccc; border-radius: 4px;" placeholder="Enter mobile no">

                <div style="display: flex; justify-content: end; margin-top: 12px; gap: 12px;">
                    <p id="cancelTest"  style="margin: 0; font-weight: 400; cursor: pointer; text-transform: uppercase; font-size:14px">Cancel</p>
                    <p style="margin: 0; font-weight: 400; cursor: pointer; text-transform: uppercase; font-size:14px">Ok</p>
                </div>
            </div>

        </div>
    </div>
    
    <!-- card5 -->
 <div class="card">
        <div class="image-wrapper">
            <i class="fa-solid fa-heart heart-icon"></i>
        </div>
        <div>
            <img src="assets/banner1.jpg" alt="Bike" />
        </div>

        <div style="height: 1px; width: 100%; background-color: #a9a9a9; margin-top: 20px;"></div>

        <div class="card-content">
            <div>
                <p class="card-title">2013 Bajaj Pulsar 150</p>
                <p class="card-sub-title">6 Month Warranty | 1 Service Free for 8 months</p>
            </div>

            <div class="card-details">
                <p>45000 km</p>
                <p>Petrol</p>
                <p>1st owner</p>
            </div>

            <div class="price-location">
                <div class="price-details">
                    <p style="color: #ff8c00; font-weight: 700; font-size: 18px;">&#8377; 35000</p>
                    <p style="font-weight: 700; text-decoration: underline;">Check EMI</p>
                </div>
                <div class="price-details">
                    <img src="assets/maps.png" alt="Location" style="width: 16px; height: 16px; margin: 0;" />
                    <p style="color:#777; font-size: 14px;">Nagpur</p>
                </div>
            </div>

            <div class="card-actions"
                style="margin-top: 20px; display: flex; justify-content: space-between; align-items: center;">
                <button class="book-btn"
                    style="padding: 10px 15px; background-color: rgb(0, 0, 125); color: white; border: none; border-radius: 5px; cursor: pointer; font-weight: 600;">Book
                    Test Drive</button>
                <button class="contact-btn"
                    style="padding: 10px 15px; background-color: rgb(0, 0, 125); color: white; border: none; border-radius: 5px; cursor: pointer; font-weight: 600;">Contact
                    Us</button>
            </div>

            <!-- box 1 model -->

            <div class="contact-box" id="contactBox">
                <p>Contact Us</p>
                <div style="display: flex; align-items: center; gap: 10px;">
                    <img src="assets/telephone2.png" alt="" style="width: 16px; height: 16px; margin: 0;">
                    <p style="font-size: 14px; font-weight: 400;">9876543210</p>
                </div>
                <div style="display: flex; align-items: center; gap: 10px;">
                    <img src="assets/telephone2.png" alt="" style="width: 16px; height: 16px; margin: 0;">
                    <p style="font-size: 14px; font-weight: 400;">9876543210</p>
                </div>
                <div style="display: flex; align-items: center; gap: 10px;">
                    <img src="assets/telephone2.png" alt="" style="width: 16px; height: 16px; margin: 0;">
                    <p style="font-size: 14px; font-weight: 400;">9876543210</p>
                </div>

                <div id="closeBox" style="text-align: end; cursor: pointer;">
                    <p style="color: blue;">Close</p>
                </div>
            </div>


            <!-- box 2 model -->

            <div class="contact-box-test" id="contactTest">
                <p>Test Drive</p>
                <input type="number" name="" id="" style="width: 100%; padding: 8px; margin: 8px 0; border: 1px solid #ccc; border-radius: 4px;" placeholder="Enter mobile no">

                <div style="display: flex; justify-content: end; margin-top: 12px; gap: 12px;">
                    <p id="cancelTest"  style="margin: 0; font-weight: 400; cursor: pointer; text-transform: uppercase; font-size:14px">Cancel</p>
                    <p style="margin: 0; font-weight: 400; cursor: pointer; text-transform: uppercase; font-size:14px">Ok</p>
                </div>
            </div>

        </div>
    </div>
    <!-- card6 -->

     <div class="card">
        <div class="image-wrapper">
            <i class="fa-solid fa-heart heart-icon"></i>
        </div>
        <div>
            <img src="assets/banner1.jpg" alt="Bike" />
        </div>

        <div style="height: 1px; width: 100%; background-color: #a9a9a9; margin-top: 20px;"></div>

        <div class="card-content">
            <div>
                <p class="card-title">2013 Bajaj Pulsar 150</p>
                <p class="card-sub-title">6 Month Warranty | 1 Service Free for 8 months</p>
            </div>

            <div class="card-details">
                <p>45000 km</p>
                <p>Petrol</p>
                <p>1st owner</p>
            </div>

            <div class="price-location">
                <div class="price-details">
                    <p style="color: #ff8c00; font-weight: 700; font-size: 18px;">&#8377; 35000</p>
                    <p style="font-weight: 700; text-decoration: underline;">Check EMI</p>
                </div>
                <div class="price-details">
                    <img src="assets/maps.png" alt="Location" style="width: 16px; height: 16px; margin: 0;" />
                    <p style="color:#777; font-size: 14px;">Nagpur</p>
                </div>
            </div>

            <div class="card-actions"
                style="margin-top: 20px; display: flex; justify-content: space-between; align-items: center;">
                <button class="book-btn"
                    style="padding: 10px 15px; background-color: rgb(0, 0, 125); color: white; border: none; border-radius: 5px; cursor: pointer; font-weight: 600;">Book
                    Test Drive</button>
                <button class="contact-btn"
                    style="padding: 10px 15px; background-color: rgb(0, 0, 125); color: white; border: none; border-radius: 5px; cursor: pointer; font-weight: 600;">Contact
                    Us</button>
            </div>

            <!-- box 1 model -->

            <div class="contact-box" id="contactBox">
                <p>Contact Us</p>
                <div style="display: flex; align-items: center; gap: 10px;">
                    <img src="assets/telephone2.png" alt="" style="width: 16px; height: 16px; margin: 0;">
                    <p style="font-size: 14px; font-weight: 400;">9876543210</p>
                </div>
                <div style="display: flex; align-items: center; gap: 10px;">
                    <img src="assets/telephone2.png" alt="" style="width: 16px; height: 16px; margin: 0;">
                    <p style="font-size: 14px; font-weight: 400;">9876543210</p>
                </div>
                <div style="display: flex; align-items: center; gap: 10px;">
                    <img src="assets/telephone2.png" alt="" style="width: 16px; height: 16px; margin: 0;">
                    <p style="font-size: 14px; font-weight: 400;">9876543210</p>
                </div>

                <div id="closeBox" style="text-align: end; cursor: pointer;">
                    <p style="color: blue;">Close</p>
                </div>
            </div>


            <!-- box 2 model -->

            <div class="contact-box-test" id="contactTest">
                <p>Test Drive</p>
                <input type="number" name="" id="" style="width: 100%; padding: 8px; margin: 8px 0; border: 1px solid #ccc; border-radius: 4px;" placeholder="Enter mobile no">

                <div style="display: flex; justify-content: end; margin-top: 12px; gap: 12px;">
                    <p id="cancelTest"  style="margin: 0; font-weight: 400; cursor: pointer; text-transform: uppercase; font-size:14px">Cancel</p>
                    <p style="margin: 0; font-weight: 400; cursor: pointer; text-transform: uppercase; font-size:14px">Ok</p>
                </div>
            </div>

        </div>
    </div>
 </div>
    


    <!-- card section end -->

    <!-- footer -->
    <footer class="bg-white pt-5 pb-3" style="border-top: 1px solid rgb(199, 199, 199);">
        <div class="container">
            <div class="row">
                <div class="col-lg-3 col-md-6 col-12">
                    <img src="./assets/logo.png" alt="logo" class="mb-3" height="50" />
                    <p class="text-dark-50 small">
                        Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut
                        labore dolore magna
                    </p>
                </div>

                <div class="col-lg-3 col-md-6 col-12">
                    <h5 class="text-uppercase fw-bold">Useful links</h5>
                    <ul class="list-unstyled mt-3">
                        <li class="mt-2" style="cursor: pointer;">
                            <Link to="#" class="text-white-50 text-decoration-none">About</Link>
                        </li>
                        <li class="mt-2" style="cursor: pointer;">
                            <Link to="#" class="text-white-50 text-decoration-none">Buy Bike</Link>
                        </li>
                        <li class="mt-2" style="cursor: pointer;">
                            <Link to="#" class="text-white-50 text-decoration-none">Sell Bike</Link>
                        </li>
                        <li class="mt-2" style="cursor: pointer;">
                            <Link to="#" class="text-white-50 text-decoration-none">Loan</Link>
                        </li>
                    </ul>
                </div>

                <div class="col-lg-3 col-md-6 col-12">
                    <h5 class="text-uppercase fw-bold">Support</h5>
                    <ul class="list-unstyled mt-3">
                        <li class="mt-2" style="cursor: pointer;">
                            <Link to="#" class="text-white-50 text-decoration-none">Login</Link>
                        </li>
                        <li class="mt-2" style="cursor: pointer;">
                            <Link to="#" class="text-white-50 text-decoration-none">My Account</Link>
                        </li>
                        <li class="mt-2" style="cursor: pointer;">
                            <Link to="#" class="text-white-50 text-decoration-none">Subscribe</Link>
                        </li>
                        <li class="mt-2" style="cursor: pointer;">
                            <Link to="#" class="text-white-50 text-decoration-none">Contact</Link>
                        </li>
                    </ul>
                </div>

                <div class="col-lg-3 col-md-6 col-12">
                    <h5 class="text-uppercase fw-bold">Contact Details</h5>
                    <ul class="list-unstyled mt-3 text-dark-50 small">
                        <li class="mt-1" style="cursor: pointer;">rightchoicecompany@gmail.com</li>
                        <li class="mt-2" style="cursor: pointer;">+999999999</li>
                        <li class="mt-2" style="cursor: pointer;">
                            123 Main St, Springfield, IL 62704, <br />
                            Opp. Berry Hill, United States
                        </li>
                    </ul>
                </div>
            </div>
        </div>

        <hr class="my-4 text-dark-50" style="height: 1px;" />

        <div class="container">

            <div class="row text-lg-center text-md-start">
                <div class="col-md-4 mb-2">
                    <p class="mb-0" style="cursor: pointer;">Terms & Conditions</p>
                </div>
                <div class="col-md-4 mb-2">
                    <p class="mb-0" style="cursor: pointer;">All rights reserved @allstates</p>
                </div>
                <div class="col-md-4 mb-2">
                    <p class="mb-0" style="cursor: pointer;">Developed by Gym Influencer</p>
                </div>
            </div>
        </div>

    </footer>

    
    <!-- filter code start -->
  <!-- Filter Button -->
<button class="filter-btn" onclick="toggleFilterSidebar()">
    <i class="fa-solid fa-sliders"></i>
</button>

<!-- Filter Sidebar -->
<div id="filterSidebar" class="filter-sidebar">
    <div class="filter-header">
        <h5>Filters</h5>
        <span class="close-btn" onclick="toggleFilterSidebar()">&times;</span>
    </div>

    <div class="filter-body">
        <p>Price Range</p>
        <input type="range" min="1000" max="100000" value="50000" class="form-range">
        <label>Rs.12000</label>

        <!-- <p>Brand</p>
        <div>
            <input type="checkbox" > <label >Bajaj</label><br>
            <input type="checkbox" > <label >Hero</label><br>
            <input type="checkbox" > <label >Honda</label><br>
            <input type="checkbox" > <label >JAWA</label><br>
            <input type="checkbox" > <label >KTM</label><br>
            <input type="checkbox" > <label >Piaggio</label><br>
            <input type="checkbox" > <label >TVS</label><br>
            <input type="checkbox" > <label >Suzuki</label><br>
            <input type="checkbox" > <label >Yamaha</label><br>
            <input type="checkbox" > <label >OLA</label><br>
            
        </div> -->

        <div class="filter-box">
        <div class="dropdown">
            <button class="dropdown-btn">
            Brand <i class="fa-solid fa-chevron-down"></i>
            </button>
            <div class="dropdown-content">
            <label><input type="checkbox"> Bajaj</label><br>
            <label><input type="checkbox"> Hero</label><br>
            <label><input type="checkbox"> Honda</label><br>
            <label><input type="checkbox"> JAWA</label><br>
            <label><input type="checkbox"> KTM</label><br>
            <label><input type="checkbox"> Piaggio</label><br>
            <label><input type="checkbox"> TVS</label><br>
            <label><input type="checkbox"> Suzuki</label><br>
            <label><input type="checkbox"> Yamaha</label><br>
            <label><input type="checkbox"> OLA</label><br>
            </div>
        </div>
        </div>


        
        <p >Fuel Type</p>
        <div>
            <input type="checkbox" > <label >Petrol</label><br>
            <input type="checkbox" > <label >Electric(EV)</label><br>
        </div>

        
        <p >No. of Owner</p>
        <div>
            <input type="checkbox" > <label >1st Owner</label><br>
            <input type="checkbox" > <label >2nd Owner</label><br>
            <input type="checkbox" > <label >3rd Owner</label><br>
            <input type="checkbox" > <label >Other</label><br>
            

        <div class="filter-footer">
        <button class="apply-filter-btn">Apply Filter</button>
        </div><br>
    </div>
</div>


    <!-- filter code end -->

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.bundle.min.js"
        integrity="sha384-kenU1KFdBIe4zVF0s0G1M5b4hcpxyD9F7jL+jjXkk+Q2h455rYXK/7HAuoJl+0I4" crossorigin="anonymous">
        </script>
    <script src="./script.js"></script>

    <script>
        const minSlider = document.querySelector('.min_val');
        const maxSlider = document.querySelector('.max_val');
        const minPriceLabel = document.querySelector('.min-price');
        const maxPriceLabel = document.querySelector('.max-price');
        const sliderTrack = document.querySelector('.slider-track');

        const minGap = 1000; // Minimum allowed gap between sliders
        const sliderMaxValue = parseInt(minSlider.max);

        function updateSliderTrack() {
            const minVal = parseInt(minSlider.value);
            const maxVal = parseInt(maxSlider.value);
            const percent1 = (minVal / sliderMaxValue) * 100;
            const percent2 = (maxVal / sliderMaxValue) * 100;
            sliderTrack.style.left = percent1 + "%";
            sliderTrack.style.right = (100 - percent2) + "%";
        }

        function updateLabels() {
            minPriceLabel.textContent = "₹ " + minSlider.value;
            maxPriceLabel.textContent = "₹ " + maxSlider.value;
        }

        minSlider.addEventListener('input', () => {
            if (parseInt(maxSlider.value) - parseInt(minSlider.value) <= minGap) {
                minSlider.value = parseInt(maxSlider.value) - minGap;
            }
            updateSliderTrack();
            updateLabels();
        });

        maxSlider.addEventListener('input', () => {
            if (parseInt(maxSlider.value) - parseInt(minSlider.value) <= minGap) {
                maxSlider.value = parseInt(minSlider.value) + minGap;
            }
            updateSliderTrack();
            updateLabels();
        });

        // Initialize
        window.addEventListener('DOMContentLoaded', () => {
            updateSliderTrack();
            updateLabels();
        });
    </script>
    <!-- card script -->
     
    <script>
        const contactBtn = document.querySelector(".contact-btn");
        const contactBox = document.getElementById("contactBox");
        const closeBox = document.getElementById("closeBox");

        const testDriveBox = document.getElementById("contactTest");
        const bookBtn = document.querySelector(".book-btn");

        const closeContact = document.getElementById("closeContact");
        const cancelTest = document.getElementById("cancelTest");

        contactBtn.addEventListener("click", () => {
            contactBox.style.display = "block";
            testDriveBox.style.display = "none";
        });

        closeBox.addEventListener("click", () => {
            contactBox.style.display = "none";
        });

        bookBtn.addEventListener("click", () => {
            testDriveBox.style.display = "block";
            contactBox.style.display = "none";
        });

        cancelTest.addEventListener("click", () => {
            testDriveBox.style.display = "none";
        });

          function toggleFilterSidebar() {
            document.getElementById("filterSidebar").classList.toggle("active");
        }
        
        document.querySelectorAll(".dropdown-btn").forEach(btn => {
  btn.addEventListener("click", function () {
    let dropdown = this.parentElement;
    dropdown.classList.toggle("show");
  });
});



    </script>

</body>

</html>