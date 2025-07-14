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


    <div class="container-fluid mt-lg-5" id="butbike">
        <div class="row" id="home" style="gap: 1rem;">
            <div class="col-lg-3 p-0 d-none d-lg-block">
                <div class="filterSideNav">
                    <div class="pt-sm-5 pt-lg-0 pt-5">
                        <h4 class="text-center text-lg-start mt-5">Filters</h4>
                    </div>
                    <div class="double-slder-box mb-4">
                        <p style="font-weight: 500;">Price</p>
                        <div class="range-slider">
                            <span class="slider-track"></span>
                            <input type="range" name="min_val" class="min_val" min="1000" max="12000" value="2000" style="margin-top: 5px;">
                            <input type="range" name="max_val" class="max_val" min="1000" max="12000" value="7000" style="margin-top: 5px;">
                        </div>
                        <div class="d-flex justify-content-between mt-2">
                            <div class="min-price"> 1000</div>
                            <div class="max-price"> 12000</div>
                        </div>
                    </div>
                    <div style="border: 1px solid gray; padding: 10px 20px;">
                        <p style="font-weight: 500;">Brand</p>
                        <div class="row">
                            <div class="col-lg-4 col-sm-12 col-12 mb-3">
                                <input type="checkbox" name="" id="">
                                <label for="">Bajaj</label>
                            </div>
                            <div class="col-lg-4 col-sm-12 col-12 mb-3">
                                <input type="checkbox" name="" id="">
                                <label for="">Hero</label>
                            </div>
                            <div class="col-lg-4 col-sm-12 col-12 mb-3">
                                <input type="checkbox" name="" id="">
                                <label for="">Honda</label>
                            </div>
                            <div class="col-lg-4 col-sm-12 col-12 mb-3">
                                <input type="checkbox" name="" id="">
                                <label for="">JAWA</label>
                            </div>
                            <div class="col-lg-4 col-sm-12 col-12 mb-3">
                                <input type="checkbox" name="" id="">
                                <label for="">KTM</label>
                            </div>
                            <div class="col-lg-4 col-sm-12 col-12 mb-3">
                                <input type="checkbox" name="" id="">
                                <label for="">Piaggio</label>
                            </div>
                            <div class="col-lg-4 col-sm-12 col-12 mb-3">
                                <input type="checkbox" name="" id="">
                                <label for="">TVS</label>
                            </div>
                            <div class="col-lg-4 col-sm-12 col-12 mb-3">
                                <input type="checkbox" name="" id="">
                                <label for="">Suzuki</label>
                            </div>
                            <div class="col-lg-4 col-sm-12 col-12 mb-3">
                                <input type="checkbox" name="" id="">
                                <label for="">Yamaha</label>
                            </div>
                            <div class="col-lg-4 col-sm-12 col-12 mb-3">
                                <input type="checkbox" name="" id="">
                                <label for="">OLA</label>
                            </div>
                        </div>
                    </div>
                    <div style="border: 1px solid gray; padding: 10px 20px;  margin-top: 20px;">
                        <p style="font-weight: 500;">Fuel Type</p>
                        <div class="row">
                            <div class="col-lg-6 col-sm-12 col-12 mb-3">
                                <input type="checkbox" name="" id="">
                                <label for="">Petrol</label>
                            </div>
                            <div class="col-lg-6 col-sm-12 col-12 mb-3">
                                <input type="checkbox" name="" id="">
                                <label for="">Electric(EV)</label>
                            </div>
                        </div>
                    </div>
                    <div style="border: 1px solid gray; padding: 10px 20px;  margin-top: 20px; margin-bottom: 20px;">
                        <p style="font-weight: 500;">No of Owner</p>
                        <div class="row">
                            <div class="col-lg-6 col-sm-12 col-12 mb-3">
                                <input type="checkbox" name="" id="">
                                <label for="">1st Owner</label>
                            </div>
                            <div class="col-lg-6 col-sm-12 col-12 mb-3">
                                <input type="checkbox" name="" id="">
                                <label for="">2nd Owner</label>
                            </div>
                            <div class="col-lg-6 col-sm-12 col-12 mb-3">
                                <input type="checkbox" name="" id="">
                                <label for="">3rd Owner</label>
                            </div>
                            <div class="col-lg-6 col-sm-12 col-12 mb-3">
                                <input type="checkbox" name="" id="">
                                <label for="">Other</label>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <div class="col-lg-8 col-sm-12 col-12">
                <div class="pt-sm-5 pt-lg-0 pt-5">
                    <h4 class="text-center text-lg-start mt-5">Available Bikes</h4>
                    <div class="row pb-4 mx-auto">
                        <div class="col-lg-4 col-md-6 col-12">
                            <div class="cards">
                                <img src="./assets/banner1.jpg" alt="" class="w-100 img-fluid"
                                    style="border-radius: 7px;">

                                <div class="cards-content">
                                    <div class="w-50">
                                        <h5 class="">TVS Ronin xuv 700</h5>
                                    </div>
                                    <div class="price-div">
                                        <p style="color: #FFAC1C; font-weight: 600;">&#8377; 50000 /-</p>
                                    </div>
                                </div>

                                <div class="desc">
                                    <p>20000km</p>
                                    <p>Petrol</p>
                                    <p>1st Ownwer</p>
                                </div>

                                <div class="btn-div">
                                    <i class="fa-solid fa-trash" style="color: #f82f08;"></i>
                                    <button class="btn" style="background-color: #1c37d9; color: white;">
                                        Mark Sold
                                    </button>
                                </div>
                            </div>
                        </div>
                        <div class="col-lg-4 col-md-6 col-12">
                            <div class="cards">
                                <img src="./assets/banner1.jpg" alt="" class="w-100 img-fluid"
                                    style="border-radius: 7px;">

                                <div class="cards-content">
                                    <div class="w-50">
                                        <h5 class="">TVS Ronin xuv 700</h5>
                                    </div>
                                    <div class="price-div">
                                        <p style="color: #FFAC1C; font-weight: 600;">&#8377; 50000 /-</p>
                                    </div>
                                </div>

                                <div class="desc">
                                    <p>20000km</p>
                                    <p>Petrol</p>
                                    <p>1st Ownwer</p>
                                </div>

                                <div class="btn-div">
                                    <i class="fa-solid fa-trash" style="color: #f82f08;"></i>
                                    <button class="btn" style="background-color: #1c37d9; color: white;">
                                        Mark Sold
                                    </button>
                                </div>
                            </div>
                        </div>
                        <div class="col-lg-4 col-md-6 col-12">
                            <div class="cards">
                                <img src="./assets/banner1.jpg" alt="" class="w-100 img-fluid"
                                    style="border-radius: 7px;">

                                <div class="cards-content">
                                    <div class="w-50">
                                        <h5 class="">TVS Ronin xuv 700</h5>
                                    </div>
                                    <div class="price-div">
                                        <p style="color: #FFAC1C; font-weight: 600;">&#8377; 50000 /-</p>
                                    </div>
                                </div>

                                <div class="desc">
                                    <p>20000km</p>
                                    <p>Petrol</p>
                                    <p>1st Ownwer</p>
                                </div>

                                <div class="btn-div">
                                    <i class="fa-solid fa-trash" style="color: #f82f08;"></i>
                                    <button class="btn" style="background-color: #1c37d9; color: white;">
                                        Mark Sold
                                    </button>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>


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
            minPriceLabel.textContent =  minSlider.value;
            maxPriceLabel.textContent =  maxSlider.value;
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

</body>

</html>