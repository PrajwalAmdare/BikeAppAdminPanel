<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css" rel="stylesheet"
        integrity="sha384-rbsA2VBKQhggwzxH7pPCaAqO46MgnOM80zW1RWuH61DGLwZJEdK2Kadq2F9CUG65" crossorigin="anonymous">
    <link rel="stylesheet" href="./style.css">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css" rel="stylesheet">

    <!-- flat flatpickr -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/flatpickr/dist/flatpickr.min.css">
    <script src="https://cdn.jsdelivr.net/npm/flatpickr"></script>

    <title>Right Choice Bike Bazar</title>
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
    <div class="container" id="butbike" style="margin-top: 80px;">
        <div class="py-4">
            <h1 class="text-center">EMI Calculator</h1>
        </div>
        <div class="row">
            <div class="col-lg-6 col-sm-12 col-12">
                <form action="">
                    <div class="row mt-4">
                        <div class="col-lg-12 col-sm-12 col-12 mb-5">
                            <input id="yearPicker" class="form-control" placeholder="Total Sell Amount" />
                        </div>
                        <div class="col-lg-12 col-sm-12 col-12 mb-5">
                            <input id="yearPicker" class="form-control" placeholder="Down Payment" />
                        </div>
                        <div class="col-lg-12 col-sm-12 col-12 mb-3 mt-2">
                            <label class="mb-1">Interest Rate</label>
                            <div class="" style="gap: 1rem;">
                                <input type="range" class="form-range" min="0" max="100" value="50" />
                                <p id="display1" class="text-center mt-3" style="font-size: 30px; font-weight: 600; color: #0d6efd;">16 %</p>
                            </div>
                        </div>

                        <div class="col-lg-12 col-sm-12 col-12 mb-3 mt-2">
                            <label class="mb-1">Interest Rate</label>
                            <div class="" style="gap: 1rem;">
                                <input type="range" class="form-range" min="0" max="100" value="50" />
                                <p id="display1" class="text-center mt-3" style="font-size: 30px; font-weight: 600; color: #0d6efd;">6 Months</p>
                            </div>
                        </div>
                    </div>
                </form>
            </div>
            <div class="col-lg-1 justify-content-center d-none d-lg-flex align-items-center">
                <div style="width: 1.5px; height: 100%; background-color: #e9e9e9;"></div>
            </div>
            <div class="col-lg-5 col-sm-12 col-12">
                <div class="mt-2">
                    <p style="font-size: 30px; text-align: center;">Your Loan EMI is</p>
                    <p class="text-center" style="font-weight: 700; font-size: 40px; color: #0d6efd;">&#x20B9; 32,000 / month</p>
                </div>
            </div>






            <!-- <div class="row" id="home">
            <div class="col-lg-6 p-0 d-none d-lg-block">
                <img src="./assets/Loan.jpg" alt="logo" style="width: 100%; height: calc(100vh - 50px);" />
            </div>
            <div class="col-lg-6 col-sm-12 col-12">
                <div class="pt-sm-5 pt-lg-0 pt-5">
                    <h3 class="text-center text-lg-start mt-5">EMI Calculator</h3>
                </div>
                <form action="">
                    <div class="row mt-4">
                        <div class="col-lg-6 col-sm-12 col-12 mb-3">
                            <input id="yearPicker" class="form-control" placeholder="Total Sell Amount" />
                        </div>
                        <div class="col-lg-6 col-sm-12 col-12 mb-3">
                            <input id="yearPicker" class="form-control" placeholder="Down Payment" />
                        </div>


                        <div class="col-lg-6 col-sm-12 col-12 mb-3 mt-2">
                            <label class="mb-1">Interest Rate</label>
                            <div class="d-flex align-items-center" style="gap: 1rem;">
                                <input type="range" class="form-range" min="0" max="100" value="50" />
                                <span id="display1">50%</span>
                            </div>
                        </div>
                        <div class="col-lg-6 col-sm-12 col-12 mb-3 mt-2">
                            <label class="mb-1">Loan Tenure</label>
                            <div class="d-flex align-items-center" style="gap: 1rem;">
                                <input type="range" class="form-range w-75" min="0" max="100" value="50" />
                                <span id="display1">5 Months</span>
                            </div>
                        </div>
                    </div>
                </form>
                <div class="mt-2">
                    <p>Your Loan EMI is <span>&#x20B9; <span style="font-weight: 600;">0.00</span>/month</span></p>
                </div>
            </div>
        </div> -->
        </div>
        <script src="./script.js"></script>
</body>

</html>