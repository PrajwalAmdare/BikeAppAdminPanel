<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <title>Right Choice Bike Bazar</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css" rel="stylesheet"
        crossorigin="anonymous">
    <link rel="stylesheet" href="css/style.css">

    <!-- Font Awesome -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css" rel="stylesheet">

    <!-- Flatpickr -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/flatpickr/dist/flatpickr.min.css">
    <script src="https://cdn.jsdelivr.net/npm/flatpickr"></script>

    <!-- JSTL Brand List -->
    <c:set var="brandList" value="Bajaj,Hero,Honda,JAWA,KTM,Piaggio,TVS,Suzuki,Yamaha,OLA" />
    <c:set var="brands" value="${fn:split(brandList, ',')}" />
</head>

<body>
<jsp:include page="applicationHeader.jsp" />

<div class="container-fluid mt-lg-5" id="butbike">
    <div class="row" id="home" style="gap: 1rem;">
        <!-- Filters Section -->
        <div class="col-lg-3 p-0 d-none d-lg-block">
            <div class="filterSideNav">
                <div class="pt-sm-5 pt-lg-0 pt-5">
                    <h4 class="text-center text-lg-start mt-5">Filters</h4>
                </div>

                <!-- Price Slider -->
                <div class="double-slder-box mb-4">
                    <p style="font-weight: 500;">Price</p>
                    <div class="range-slider">
                        <span class="slider-track"></span>
                        <input type="range" class="min_val" min="1000" max="120000" value="20000">
                        <input type="range" class="max_val" min="1000" max="120000" value="70000">
                    </div>
                    <div class="d-flex justify-content-between mt-2">
                        <div class="min-price">₹1000</div>
                        <div class="max-price">₹120000</div>
                    </div>
                </div>

                <!-- Brands -->
                <div style="border: 1px solid gray; padding: 10px 20px;">
                    <p style="font-weight: 500;">Brand</p>
                    <div class="row">
                        <c:forEach var="brand" items="${brands}">
                            <div class="col-lg-4 col-sm-12 col-12 mb-3">
                                <input type="checkbox" value="${brand}">
                                <label>${brand}</label>
                            </div>
                        </c:forEach>
                    </div>
                </div>

                <!-- Fuel Type -->
                <div style="border: 1px solid gray; padding: 10px 20px; margin-top: 20px;">
                    <p style="font-weight: 500;">Fuel Type</p>
                    <div class="row">
                        <div class="col-lg-6 col-sm-12 col-12 mb-3">
                            <input type="checkbox" value="Petrol">
                            <label>Petrol</label>
                        </div>
                        <div class="col-lg-6 col-sm-12 col-12 mb-3">
                            <input type="checkbox" value="Electric(EV)">
                            <label>Electric(EV)</label>
                        </div>
                    </div>
                </div>

                <!-- Ownership -->
                <div style="border: 1px solid gray; padding: 10px 20px; margin-top: 20px; margin-bottom: 20px;">
                    <p style="font-weight: 500;">No of Owner</p>
                    <div class="row">
                        <div class="col-lg-6 col-sm-12 col-12 mb-3">
                            <input type="checkbox" value="1st owner">
                            <label>1st Owner</label>
                        </div>
                        <div class="col-lg-6 col-sm-12 col-12 mb-3">
                            <input type="checkbox" value="2nd owner">
                            <label>2nd Owner</label>
                        </div>
                        <div class="col-lg-6 col-sm-12 col-12 mb-3">
                            <input type="checkbox" value="3rd owner">
                            <label>3rd Owner</label>
                        </div>
                        <div class="col-lg-6 col-sm-12 col-12 mb-3">
                            <input type="checkbox" value="Other">
                            <label>Other</label>
                        </div>
                    </div>
                </div>

                <!-- Apply Filters -->
                <div class="text-center mt-3">
                    <button class="btn btn-primary" id="applyFiltersBtn">Apply Filters</button>
                </div>
            </div>
        </div>

        <!-- Bikes Section -->
        <div class="col-lg-8 col-sm-12 col-12">
            <div class="pt-sm-5 pt-lg-0 pt-5">
                <h4 class="text-center text-lg-start mt-5">Available Bikes</h4>
                <div class="row pb-4 mx-auto" id="bikeContainer">
                    <!-- Bikes will be rendered here -->
                </div>
            </div>
        </div>
    </div>
</div>

<jsp:include page="applicationFooter.jsp" />

<!-- Scripts -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.bundle.min.js" crossorigin="anonymous"></script>
<script src="js/script.js"></script>


<script type="text/javascript">
const minSlider = document.querySelector('.min_val');
const maxSlider = document.querySelector('.max_val');
const minPriceLabel = document.querySelector('.min-price');
const maxPriceLabel = document.querySelector('.max-price');
const sliderTrack = document.querySelector('.slider-track');
const minGap = 1000;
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

const API_URL = "http://localhost:8080/getAllUserData"; // Change this to your actual backend URL

function loadBikes() {
    const minPrice = parseInt(document.querySelector('.min_val').value) || 0;
    const maxPrice = parseInt(document.querySelector('.max_val').value) || 9999999;

    const brands = Array.from(document.querySelectorAll('input[type="checkbox"]:checked'))
        .map(cb => cb.value);

    const queryParams = new URLSearchParams({
        minPrice,
        maxPrice,
        brands: brands.join(',')
    });

    fetch(`${API_URL}?${queryParams.toString()}`)
        .then(res => res.json())
        .then(bikes => {
            console.log("Fetched bikes data:", bikes); // See what API returns

            const container = document.getElementById("bikeContainer");
            container.innerHTML = "";

            if (!Array.isArray(bikes) || bikes.length === 0) {
                container.innerHTML = "<p>No bikes available.</p>";
                return;
            }

            let hasBikes = false;

            bikes.forEach((bike, index) => {
                console.log(`Processing bike ${index}:`, bike);

                if (bike.statusOfBike === "Available") {
                    hasBikes = true;

                    // Build full image URLs (adjust path if images are hosted differently)
                    const imageUrl = `uploads/${bike.bike1imageName}`;

                    const card = `
                        <div class="col-lg-4 col-md-6 col-12 mb-4">
                            <div class="cards">
                                <img src="${imageUrl}" 
                                     alt="${bike.models}" 
                                     class="w-100 img-fluid" 
                                     style="border-radius:7px;height:200px;object-fit:cover;">
                                <div class="cards-content">
                                    <h5>${bike.brand} ${bike.models} ${bike.veriant}</h5>
                                    <p style="color:#FFAC1C;font-weight:600;">₹ ${bike.price} /-</p>
                                </div>
                                <div class="desc">
                                    <p>${bike.drivenKms || 0} km</p>
                                    <p>${bike.fuel || 'N/A'}</p>
                                    <p>${bike.noOfOwner || 'N/A'}</p>
                                </div>
                                <div class="btn-div d-flex justify-content-between">
                                    <i class="fa-solid fa-trash" style="color:#f82f08;" onclick="deleteBike(${bike.id})"></i>
                                    <button class="btn" style="background-color:#1c37d9;color:white;" onclick="markSold(${bike.id})">
                                        Mark Sold
                                    </button>
                                </div>
                            </div>
                        </div>`;
                    container.insertAdjacentHTML("beforeend", card);
                }
            });

            if (!hasBikes) {
                container.innerHTML = "<p>No bikes available.</p>";
            }
        })
        .catch(err => {
            console.error("Error loading bikes:", err);
            document.getElementById("bikeContainer").innerHTML =
                "<p>Error loading bikes. Please try again later.</p>";
        });
}


document.getElementById("applyFiltersBtn").addEventListener("click", loadBikes);
window.addEventListener("DOMContentLoaded", loadBikes);
</script>
</body>
</html>
