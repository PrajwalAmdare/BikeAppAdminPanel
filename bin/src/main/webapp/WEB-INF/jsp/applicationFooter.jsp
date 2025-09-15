<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css"
	rel="stylesheet"
	integrity="sha384-rbsA2VBKQhggwzxH7pPCaAqO46MgnOM80zW1RWuH61DGLwZJEdK2Kadq2F9CUG65"
	crossorigin="anonymous">
<link rel="stylesheet" href="css/admin.css">
<link
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css"
	rel="stylesheet">
<title>Right Choice Bike Bazar</title>
</head>
<body>

 <!-- Footer -->
   <footer class="px-4">
        <div style="width: 100%; height: 1px; background-color: #c3c3c3;"></div>

        <div class="row mt-4">
            <!-- Logo + Copyright -->
            <div class="col-md-3 mb-4">
                <img src="assets/logo.png" alt="" style="width: 90px; height: 70px;">
                <p class="text-muted mb-1 mt-4">©2019 RightChoice®</p>
                <div style="display: flex; gap: 10px; flex-wrap: wrap;">
                    <a href="#">Terms of Service</a> | <a href="#">Privacy Policy</a>
                </div>
            </div>


            <!-- Get in Touch -->
            <div class="col-md-3 mb-4">
                <h6>Get in touch</h6>
                <p class="text-muted">Questions or feedback?<br>We’d love to hear from you</p>
                <a href="#">
                    <i class="fas fa-envelope"></i> rightchoicebikebazar@gmail.com
                </a>

                <a href="#" style="line-height: 25px; margin-top: 15px;">
                    <i class="fas fa-mobile-alt"></i> +91 8380811100, +91 8380822200,
                </a>
                <a href="#" style="line-height: 10px;">
                    +91 8380833300
                </a>
                <div class="social-icons">
                    <a href="#"><i class="fab fa-facebook"></i></a>
                    <a href="#"><i class="fab fa-linkedin"></i></a>
                    <a href="#"><i class="fab fa-instagram"></i></a>
                </div>
                
                <div class="d-flex align-items-center gap-2" style="margin-top: 10px;">
                    <a href="https://www.apple.com/app-store/" target="_blank" class="bg-black d-flex gap-2 rounded-3 p-2" style="width: fit-content; cursor: pointer;">
                        <img src="./assets/apple.png" alt="" style="width: 25px; height: 29px; margin: 0;" />
                        <div class="text-white">
                            <p class="m-0" style="font-size: 8px; color: #b3b3b3;">Download on the</p>
                            <p class="m-0" style="font-size: 12px; font-weight: 600;">App Store</p>
                        </div>
                    </a>

                    <a href="https://play.google.com/store/apps/details?id=com.userapp.RightChoice" target="_blank" class="bg-black d-flex gap-2 rounded-3 p-2" style="width: fit-content; cursor: pointer;">
                        <img src="./assets/playstore.png" alt="" style="width: 25px; height: 29px; margin: 0;" />
                        <div class="text-white">
                            <p class="m-0" style="font-size: 8px; color: #b3b3b3;">Get it on</p>
                            <p class="m-0" style="font-size: 12px; font-weight: 600;">Play Store</p>
                        </div>
                    </a>

                </div>
            </div>

            <!-- Products -->
            <div class="col-md-3 mb-4">
                <h6>Help & Support</h6>
                <a href="#">FAQ's</a>
                <a href="#">Security</a>
                <a href="#">Contact Us</a>
                <a href="#">Become a partner</a>
                <a href="#">Terms & conditions</a>
            </div>


            <!-- Products -->
            <div class="col-md-3 mb-4">
                <h6>Discover</h6>
                <a href="#">Buy used bike</a>
                <a href="#">Sell used bike</a>
                <a href="#">Used bike valuation</a>
                <a href="#">Motor insurance</a>
                <a href="#">Check vehicle details</a>
                <a href="#">Scrap your bike</a>
            </div>
        </div>

        <div style="width: 100%; height: 1px; background-color: #c3c3c3;"></div>

        <div class="container mt-4">
            <div class="row text-lg-center text-md-start">
                <div class="col-md-12">
                    <p class="mb-0 text-center" style="cursor: pointer;">&copy;<span id="year"></span>
                        RightChoiceBikeBazar, All rights reserved</p>
                </div>
            </div>
        </div>
    </footer>

<script src="js/script.js"></script>
</body>
</html>