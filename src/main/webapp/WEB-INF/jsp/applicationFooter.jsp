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
<link rel="stylesheet" href="css/style.css">
<link
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css"
	rel="stylesheet">
<title>Right Choice Bike Bazar</title>
</head>
<body>

 <!-- Footer -->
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
                            <Link to="applicationBuyBike.jsp" class="text-white-50 text-decoration-none">Buy Bike</Link>
                        </li>
                        <li class="mt-2" style="cursor: pointer;">
                            <Link to="addBikeApplication.jsp" class="text-white-50 text-decoration-none">Sell Bike</Link>
                        </li>
                        <li class="mt-2" style="cursor: pointer;">
                            <Link to="loanApplication.jsp" class="text-white-50 text-decoration-none">Loan</Link>
                        </li>
                    </ul>
                </div>

                <div class="col-lg-3 col-md-6 col-12">
                    <h5 class="text-uppercase fw-bold">Support</h5>
                    <ul class="list-unstyled mt-3">
                        <li class="mt-2" style="cursor: pointer;">
                            <Link to="applicationLogin.jsp" class="text-white-50 text-decoration-none">Login</Link>
                        </li>
                        <li class="mt-2" style="cursor: pointer;">
                            <Link to="applicationProfile.jsp" class="text-white-50 text-decoration-none">My Account</Link>
                        </li>
                    </ul>
                </div>

                <div class="col-lg-3 col-md-6 col-12">
                    <h5 class="text-uppercase fw-bold">Contact Details</h5>
                    <ul class="list-unstyled mt-3 text-dark-50 small">
                        <li class="mt-1" style="cursor: pointer;">rightchoicebikebazar@gmail.com</li>
                        <li class="mt-2" style="cursor: pointer;">M 8380811100 <br />
																	M 8380822200 <br />
																	M 8380833300</li>
                        <li class="mt-2" style="cursor: pointer;">
                            Hansapuri,Old Bhandara Road, <br />
                            Bhaghwagar Chowk Nagpur-440018 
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
                    <p class="mb-0" style="cursor: pointer;">All rights reserved @BuyBike</p>
                </div>
                <div class="col-md-4 mb-2">
                    <p class="mb-0" style="cursor: pointer;">Developed by Bike Service</p>
                </div>
            </div>
        </div>

    </footer>

<script src="js/script.js"></script>
</body>
</html>