<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<!DOCTYPE html>
<html lang="en">

<head>
  <meta charset="UTF-8">
  <title>Right Choice Bike Bazar</title>
  <meta name="viewport" content="width=device-width, initial-scale=1.0">

  <!-- Bootstrap (async for non-blocking load) -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css" rel="stylesheet" crossorigin="anonymous">
  <link rel="stylesheet" href="css/style.css">
  
  <!-- jQuery (defer for faster parsing) -->
  <script src="https://code.jquery.com/jquery-3.6.0.min.js" defer></script>
  
  <!-- Font Awesome (async) -->
  <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css" rel="stylesheet" media="print" onload="this.media='all'"> <!-- Async load -->

  <!-- Preload critical CSS for faster rendering -->
  <link rel="preload" href="css/style.css" as="style">
  
  <!-- JSTL Brand List -->
  <c:set var="brandList" value="Bajaj,Hero,Honda,JAWA,KTM,Piaggio,TVS,Suzuki,Yamaha,OLA" />
  <c:set var="brands" value="${fn:split(brandList, ',')}" />
</head>

<body>
  <jsp:include page="applicationHeader.jsp" />

  <div class="container-fluid mt-lg-5" id="butbike">
    <div class="row" id="home" style="gap: 1rem;">
      <!-- Filters Section (unchanged) -->
      <div class="col-lg-3 p-0 d-none d-lg-block">
        <div class="filterSideNav">
          <div class="pt-sm-5 pt-lg-0 pt-5">
            <h4 class="text-center text-lg-start mt-5">Filters</h4>
          </div>

          <!-- Price Slider (unchanged) -->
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

          <!-- Brands (unchanged) -->
          <div style="border: 1px solid gray; padding: 10px 20px;">
            <p style="font-weight: 500;">Brand</p>
            <div class="row">
              <c:forEach var="brand" items="${brands}">
                <div class="col-lg-4 col-sm-12 col-12 mb-3">
                  <input type="checkbox" value="${brand}"> <label>${brand}</label>
                </div>
              </c:forEach>
            </div>
          </div>

          <!-- Fuel Type (unchanged) -->
          <div style="border: 1px solid gray; padding: 10px 20px; margin-top: 20px;">
            <p style="font-weight: 500;">Fuel Type</p>
            <div class="row">
              <div class="col-lg-6 col-sm-12 col-12 mb-3">
                <input type="checkbox" value="Petrol"> <label>Petrol</label>
              </div>
              <div class="col-lg-6 col-sm-12 col-12 mb-3">
                <input type="checkbox" value="Electric(EV)"> <label>Electric(EV)</label>
              </div>
            </div>
          </div>

          <!-- Ownership (unchanged) -->
          <div style="border: 1px solid gray; padding: 10px 20px; margin-top: 20px; margin-bottom: 20px;">
            <p style="font-weight: 500;">No of Owner</p>
            <div class="row">
              <div class="col-lg-6 col-sm-12 col-12 mb-3">
                <input type="checkbox" value="1st owner"> <label>1st Owner</label>
              </div>
              <div class="col-lg-6 col-sm-12 col-12 mb-3">
                <input type="checkbox" value="2nd owner"> <label>2nd Owner</label>
              </div>
              <div class="col-lg-6 col-sm-12 col-12 mb-3">
                <input type="checkbox" value="3rd owner"> <label>3rd Owner</label>
              </div>
              <div class="col-lg-6 col-sm-12 col-12 mb-3">
                <input type="checkbox" value="Other"> <label>Other</label>
              </div>
            </div>
          </div>

          <!-- Apply Filters (unchanged) -->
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
            <!-- Loading spinner as placeholder -->
            <div class="text-center my-5">
              <div class="spinner-border text-primary" role="status">
                <span class="visually-hidden">Loading...</span>
              </div>
              <p>Loading bikes...</p>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>

  <jsp:include page="applicationFooter.jsp" />

  <!-- Scripts (defer for non-blocking) -->
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.bundle.min.js" crossorigin="anonymous" defer></script>
  <script src="js/applicationBuyBike.js" defer></script>
  
  <!-- Inline slider script (unchanged, but moved to end for better load order) -->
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
  </script>
</body>
</html>
