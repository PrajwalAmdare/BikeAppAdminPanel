<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css"
          rel="stylesheet"
          integrity="sha384-rbsA2VBKQhggwzxH7pPCaAqO46MgnOM80zW1RWuH61DGLwZJEdK2Kadq2F9CUG65"
          crossorigin="anonymous">
    <link rel="stylesheet" href="css/style.css">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css"
          rel="stylesheet">
    <title>Right Choice Bike Bazar</title>
</head>
<body>

    <nav class="navbar navbar-expand-md navbar-dark navbar-custom fixed-top shadow-sm">
        <div class="container-fluid px-4">
            <a class="navbar-brand" href="#">
                <img src="./assets/logo.png" alt="Logo" width="80">
            </a>

            <button class="navbar-toggler" type="button"
                    data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span>
                    <img src="./assets/menu.png" alt="menu_icon"
                         class="img-fluid" width="30" height="30">
                </span>
                <!-- Bootstrap Icons used -->
            </button>

            <div class="collapse navbar-collapse justify-content-center" id="navbarNav">
                <ul class="navbar-nav mb-2 mb-md-0">
                    <li class="nav-item">
                        <a class="nav-link custom-nav-link active" aria-current="page" href="applicationHome">HOME</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link custom-nav-link" href="applicationBuyBike">BUY BIKE</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link custom-nav-link" href="addBikeApplication">SELL BIKE</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link custom-nav-link" href="applicationLoan">LOAN</a>
                    </li>
                </ul>
            </div>

            <div class="d-none d-md-flex gap-3">
                <a href="applicationLocation" class="btn btn-custom">
                    <img src="./assets/location.png" alt="" width="20" height="20" class="img-fluid">
                    <span class="ms-2" id="citySpan">Select City</span>
                </a>
                <div class="nav-item dropdown d-flex align-items-center gap-2">
                    <a href="#" class="nav-link dropdown-toggle"
                       data-bs-toggle="dropdown" aria-expanded="false">
                        <img src="./assets/profile.png" alt="" width="20" height="20" class="img-fluid">
                    </a>
                    <ul class="dropdown-menu dropdown-menu-end">
                        <li>
                            <a class="dropdown-item" href="applicationProfile">
                                <img src="./assets/prof.png" alt="" width="15" height="15" class="img-fluid">
                                <span class="ms-2">My Profile</span>
                            </a>
                        </li>
                        <li>
                            <a class="dropdown-item" href="applicationFavorite">
                                <img src="./assets/favourite.png" alt="" width="15" height="15" class="img-fluid">
                                <span class="ms-2">Favourites</span>
                            </a>
                        </li>
                        <li>
                            <a class="dropdown-item" href="applicationMyBike">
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
                            <a class="dropdown-item" href="applicationlogin">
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

    <script src="js/script.js"></script>
    <script>
document.addEventListener("DOMContentLoaded", function () {
    let savedCity = sessionStorage.getItem("city");

    if (savedCity && savedCity.trim() !== "") {
        document.getElementById("citySpan").innerText = savedCity;
    } else {
        document.getElementById("citySpan").innerText = "Select City";
    }
});
</script>
    
   
</body>
</html>
