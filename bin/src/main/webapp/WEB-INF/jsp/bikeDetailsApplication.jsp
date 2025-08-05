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
    <div class="container py-5 mt-lg-5">
        <div class="row">
            <!-- Product Images -->
            <div class="col-md-6 mb-4">
                <div class="card">
                    <img src="https://images.unsplash.com/photo-1444881421460-d838c3b98f95?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w0NzEyNjZ8MHwxfHNlYXJjaHw1fHx3YXRjaHxlbnwwfDB8fHwxNzM0OTY1MTc4fDA&ixlib=rb-4.0.3&q=80&w=1080"
                        class="card-img-top" alt="Product Image">
                    <div class="card-body">
                        <div class="row g-2">
                            <div class="col-3">
                                <img src="https://images.unsplash.com/photo-1434056886845-dac89ffe9b56?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w0NzEyNjZ8MHwxfHNlYXJjaHwyfHx3YXRjaHxlbnwwfDB8fHwxNzM0OTY1MTc4fDA&ixlib=rb-4.0.3&q=80&w=1080"
                                    class="img-thumbnail" alt="Thumbnail 1">
                            </div>
                            <div class="col-3">
                                <img src="https://images.unsplash.com/photo-1495857000853-fe46c8aefc30?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w0NzEyNjZ8MHwxfHNlYXJjaHw2fHx3YXRjaHxlbnwwfDB8fHwxNzM0OTY1MTc4fDA&ixlib=rb-4.0.3&q=80&w=1080"
                                    class="img-thumbnail" alt="Thumbnail 2">
                            </div>
                            <div class="col-3">
                                <img src="https://images.unsplash.com/photo-1451859757691-f318d641ab4d?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w0NzEyNjZ8MHwxfHNlYXJjaHw3fHx3YXRjaHxlbnwwfDB8fHwxNzM0OTY1MTc4fDA&ixlib=rb-4.0.3&q=80&w=1080"
                                    class="img-thumbnail" alt="Thumbnail 3">
                            </div>
                            <div class="col-3">
                                <img src="https://images.unsplash.com/photo-1490915785914-0af2806c22b6?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w0NzEyNjZ8MHwxfHNlYXJjaHwzfHx3YXRjaHxlbnwwfDB8fHwxNzM0OTY1MTc4fDA&ixlib=rb-4.0.3&q=80&w=1080"
                                    class="img-thumbnail" alt="Thumbnail 4">
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Product Details -->
            <div class="col-md-6">
                <h1 class="h2 mb-3">Bajaj Pulsar</h1>
                <div class="mb-3">
                    <span class="h4 me-2">&#8377;35000</span>
                    <span class="text-muted text-decoration-underline cursor-pointer">Check EMI</span>
                    <!-- <span class="badge bg-danger ms-2">25% OFF</span> -->
                </div>

                <div class="mt-2">
                    <h6>Details</h6>
                    <div class="">
                        <div class="row">
                            <div class="col-12 col-lg-6 d-flex align-items-center mb-3" style="gap: 0.8rem;">
                                <div>
                                    <img src="./assets/fast-forward.png" alt="" class="bulletPts">
                                </div>
                                <div>
                                    <p class="mb-0" style="font-weight: 700;">Reg Year</p>
                                    <p class="mb-0">2013</p>
                                </div>
                            </div>
                            <div class="col-12 col-lg-6 d-flex align-items-center mb-3" style="gap: 0.8rem;">
                                <div>
                                    <img src="./assets/fast-forward.png" alt="" class="bulletPts">
                                </div>
                                <div>
                                    <p class="mb-0" style="font-weight: 700;">Brand</p>
                                    <p class="mb-0">Bajaj</p>
                                </div>
                            </div>
                            <div class="col-12 col-lg-6 d-flex align-items-center mb-3" style="gap: 0.8rem;">
                                <div>
                                    <img src="./assets/fast-forward.png" alt="" class="bulletPts">
                                </div>
                                <div>
                                    <p class="mb-0" style="font-weight: 700;">Model</p>
                                    <p class="mb-0">Pulsar</p>
                                </div>
                            </div>
                            <div class="col-12 col-lg-6 d-flex align-items-center mb-3" style="gap: 0.8rem;">
                                <div>
                                    <img src="./assets/fast-forward.png" alt="" class="bulletPts">
                                </div>
                                <div>
                                    <p class="mb-0" style="font-weight: 700;">Engine Capacity</p>
                                    <p class="mb-0">150</p>
                                </div>
                            </div>
                            <div class="col-12 col-lg-6 d-flex align-items-center mb-3" style="gap: 0.8rem;">
                                <div>
                                    <img src="./assets/fast-forward.png" alt="" class="bulletPts">
                                </div>
                                <div>
                                    <p class="mb-0" style="font-weight: 700;">KM Driven</p>
                                    <p class="mb-0">45000</p>
                                </div>
                            </div>
                            <div class="col-12 col-lg-6 d-flex align-items-center mb-3" style="gap: 0.8rem;">
                                <div>
                                    <img src="./assets/fast-forward.png" alt="" class="bulletPts">
                                </div>
                                <div>
                                    <p class="mb-0" style="font-weight: 700;">Reg Number</p>
                                    <p class="mb-0">RIGHT CHOICE</p>
                                </div>
                            </div>
                            <div class="col-12 col-lg-6 d-flex align-items-center mb-3" style="gap: 0.8rem;">
                                <div>
                                    <img src="./assets/fast-forward.png" alt="" class="bulletPts">
                                </div>
                                <div>
                                    <p class="mb-0" style="font-weight: 700;">Feul Type</p>
                                    <p class="mb-0">Petrol</p>
                                </div>
                            </div>
                            <div class="col-12 col-lg-6 d-flex align-items-center mb-3" style="gap: 0.8rem;">
                                <div>
                                    <img src="./assets/fast-forward.png" alt="" class="bulletPts">
                                </div>
                                <div>
                                    <p class="mb-0" style="font-weight: 700;">Ownership</p>
                                    <p class="mb-0">1st owner</p>
                                </div>
                            </div>
                            <div class="col-12 col-lg-6 d-flex align-items-center mb-3" style="gap: 0.8rem;">
                                <div>
                                    <img src="./assets/fast-forward.png" alt="" class="bulletPts">
                                </div>
                                <div>
                                    <p class="mb-0" style="font-weight: 700;">Insurance</p>
                                    <p class="mb-0">No</p>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="row">
                    <div class="col-12 col-lg-6 d-flex align-items-center mb-3">
                        <button class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#exampleModal">Book Test
                            Drive</button>
                        <div class="modal fade" id="exampleModal" tabindex="-1" aria-labelledby="exampleModalLabel"
                            aria-hidden="true">
                            <div class="modal-dialog">
                                <div class="modal-content">
                                    <div class="modal-header">
                                        <h5 class="modal-title" id="exampleModalLabel">Test Drive</h5>
                                        <button type="button" class="btn-close" data-bs-dismiss="modal"
                                            aria-label="Close"></button>
                                    </div>
                                    <div class="modal-body">
                                        <input type="text" class="form-control" placeholder="Enter Mobile No"
                                            aria-label="Bike Model" />
                                    </div>
                                    <div class="modal-footer">
                                        <button type="button" class="btn btn-secondary"
                                            data-bs-dismiss="modal">Cancel</button>
                                        <button type="button" class="btn btn-primary">Ok</button>
                                    </div>
                                </div>
                            </div>
                        </div>

                    </div>
                    <div class="col-12 col-lg-6 d-flex align-items-center mb-3">
                        <button class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#exampleModal1">Contact Us</button>
                        <div class="modal fade" id="exampleModal1" tabindex="-1" aria-labelledby="exampleModalLabel"
                            aria-hidden="true">
                            <div class="modal-dialog">
                                <div class="modal-content">
                                    <div class="modal-header">
                                        <h5 class="modal-title" id="exampleModalLabel">Contact Us</h5>
                                        <button type="button" class="btn-close" data-bs-dismiss="modal"
                                            aria-label="Close"></button>
                                    </div>
                                    <div class="modal-body">
                                        <div class="d-flex align-items-center pb-3" style="gap: 1rem;">
                                            <img src="./assets/telephone.png" alt="" width="20" height="20" class="img-fluid">
                                            <p class="p-0 m-0">8899656478</p>
                                        </div>

                                        <div class="d-flex align-items-center pb-3" style="gap: 1rem;">
                                            <img src="./assets/telephone.png" alt="" width="20" height="20" class="img-fluid">
                                            <p class="p-0 m-0">8899656478</p>
                                        </div>

                                        <div class="d-flex align-items-center pb-3" style="gap: 1rem;">
                                            <img src="./assets/telephone.png" alt="" width="20" height="20" class="img-fluid">
                                            <p class="p-0 m-0">8899656478</p>
                                        </div>
                                    </div>
                                    <div class="modal-footer">
                                        <button type="button" class="btn btn-secondary"
                                            data-bs-dismiss="modal">Close</button>
                                    </div>
                                </div>
                            </div>
                        </div>

                    </div>
                </div>
            </div>
        </div>
    </div>

    <script>
        // Wait for the DOM to load
        document.addEventListener("DOMContentLoaded", function () {
            // Select all thumbnail images
            const thumbnails = document.querySelectorAll(".img-thumbnail");
            // Select the main image
            const mainImage = document.querySelector(".card-img-top");

            // Loop through each thumbnail and add a click event
            thumbnails.forEach(thumbnail => {
                thumbnail.addEventListener("click", function () {
                    // Update the main image's src and alt attributes
                    mainImage.src = this.src;
                    mainImage.alt = this.alt;
                });
            });
        });
    </script>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.bundle.min.js"
        integrity="sha384-kenU1KFdBIe4zVF0s0G1M5b4hcpxyD9F7jL+jjXkk+Q2h455rYXK/7HAuoJl+0I4"
        crossorigin="anonymous"></script>

</body>

</html>