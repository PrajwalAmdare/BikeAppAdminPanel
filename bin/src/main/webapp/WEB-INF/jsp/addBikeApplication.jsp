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
    <style>

    </style>
</head>

<body>

    <!-- navbar code -->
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

    <!-- Buy Bike -->
    <div class="container-fluid mt-lg-5" id="butbike">
        <div class="row" id="home">
            <div class="col-lg-4 p-0 d-none d-lg-block">
                <img src="./assets/buyBike.jpg" alt="logo" style="width: 100%; height: 100%;" />
            </div>
            <div class="col-lg-8 col-sm-12 col-12">
                <div class="pt-sm-5 pt-lg-0 pt-5">
                    <h1 class="text-center text-lg-start mt-5">Add Bike</h1>
                </div>
                <form action="">
                    <div class="row mt-4">
                        <div class="col-lg-4 col-sm-12 col-12 mb-3">
                            <select class="form-select" aria-label="Default select example">
                                <option selected>Select Fuel</option>
                                <option value="1">One</option>
                                <option value="2">Two</option>
                                <option value="3">Three</option>
                            </select>
                        </div>
                        <div class="col-lg-4 col-sm-12 col-12 mb-3">
                            <select class="form-select" aria-label="Default select example">
                                <option selected>Select Brand</option>
                                <option value="1">One</option>
                                <option value="2">Two</option>
                                <option value="3">Three</option>
                            </select>
                        </div>
                        <div class="col-lg-4 col-sm-12 col-12 mb-3">
                            <select class="form-select" aria-label="Default select example">
                                <option selected>Select Model</option>
                                <option value="1">One</option>
                                <option value="2">Two</option>
                                <option value="3">Three</option>
                            </select>
                        </div>
                        <div class="col-lg-4 col-sm-12 col-12 mb-3">
                            <select class="form-select" aria-label="Default select example">
                                <option selected>Select Variant</option>
                                <option value="1">One</option>
                                <option value="2">Two</option>
                                <option value="3">Three</option>
                            </select>
                        </div>
                        <div class="col-lg-4 col-sm-12 col-12 mb-3">
                            <input id="yearPicker" class="form-control" placeholder="Select Year of Purchase" />
                        </div>
                        <div class="col-lg-4 col-sm-12 col-12 mb-3">
                            <select class="form-select" aria-label="Default select example">
                                <option selected>Select Ownership</option>
                                <option value="1">One</option>
                                <option value="2">Two</option>
                                <option value="3">Three</option>
                            </select>
                        </div>
                        <div class="col-lg-4 col-sm-12 col-12 mb-3">
                            <input type="text" class="form-control" placeholder="Enter Vehicle No"
                                aria-label="Bike Model" />
                        </div>
                        <div class="col-lg-4 col-sm-12 col-12 mb-3">
                            <input type="text" class="form-control" placeholder="Enter Location"
                                aria-label="Bike Model" />
                        </div>
                        <div class="col-lg-4 col-sm-12 col-12 mb-3">
                            <input type="text" class="form-control" placeholder="Enter Price" aria-label="Bike Model" />
                        </div>
                        <div class="col-lg-4 col-sm-12 col-12 mb-3">
                            <input type="text" class="form-control" placeholder="Enter Driven Kilometers"
                                aria-label="Bike Model" />
                        </div>
                        <div class="col-lg-4 col-sm-12 col-12 mb-3">
                            <select class="form-select" aria-label="Default select example">
                                <option selected>Insurance Validation</option>
                                <option value="1">One</option>
                                <option value="2">Two</option>
                                <option value="3">Three</option>
                            </select>
                        </div>
                        <div class="col-lg-4 col-sm-12 col-12 mb-3">
                            <input type="text" class="form-control" placeholder="Enter RTO" aria-label="Bike Model" />
                        </div>
                        <div class="col-lg-4 col-sm-12 col-12 mb-3">
                            <select class="form-select" aria-label="Default select example">
                                <option selected>Select City</option>
                                <option value="1">One</option>
                                <option value="2">Two</option>
                                <option value="3">Three</option>
                            </select>
                        </div>

                    </div>
                    <div class="row">
                        <div class="col-lg-3 col-sm-12 col-12 mb-3">
                            <input type="file" class="form-control" aria-label="Bike Model" />
                        </div>
                        <div class="col-lg-3 col-sm-12 col-12 mb-3">
                            <input type="file" class="form-control" aria-label="Bike Model" />
                        </div>
                        <div class="col-lg-3 col-sm-12 col-12 mb-3">
                            <input type="file" class="form-control" aria-label="Bike Model" />
                        </div>
                        <div class="col-lg-3 col-sm-12 col-12 mb-3">
                            <input type="file" class="form-control" aria-label="Bike Model" />
                        </div>
                    </div>

                    <div class="row">
                        <div class="col-lg-12 col-sm-12 col-12 mb-3 text-center mt-3">
                            <button class="btn btn-success ">Save</button>
                        </div>
                    </div>
                </form>
            </div>
        </div>
    </div>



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




    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.bundle.min.js"
        integrity="sha384-kenU1KFdBIe4zVF0s0G1M5b4hcpxyD9F7jL+jjXkk+Q2h455rYXK/7HAuoJl+0I4" crossorigin="anonymous">
        </script>
    <script src="./script.js"></script>
</body>

</html>