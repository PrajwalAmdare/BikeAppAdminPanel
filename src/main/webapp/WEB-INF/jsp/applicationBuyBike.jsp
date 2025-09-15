<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css"
	rel="stylesheet"
	integrity="sha384-rbsA2VBKQhggwzxH7pPCaAqO46MgnOM80zW1RWuH61DGLwZJEdK2Kadq2F9CUG65"
	crossorigin="anonymous">
<link rel="stylesheet" href="style.css">
<link
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css"
	rel="stylesheet">

<!-- flat flatpickr -->
<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/flatpickr/dist/flatpickr.min.css">
<link
	href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap-datepicker/1.9.0/css/bootstrap-datepicker.min.css"
	rel="stylesheet">
<script src="https://cdn.jsdelivr.net/npm/flatpickr"></script>

<!-- font awesome -->
<script src="https://kit.fontawesome.com/ae73087723.js"
	crossorigin="anonymous"></script>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">
<!-- Bootstrap Datepicker CSS -->
<link
	href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap-datepicker/1.9.0/css/bootstrap-datepicker.min.css"
	rel="stylesheet">

<title>Right Choice Bike Bazar</title>

<style>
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
	box-shadow: 0 4px 8px rgba(0, 0, 0, 0.3);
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
	box-shadow: -3px 0 8px rgba(0, 0, 0, 0.2);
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

.filter-body p {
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
	overflow-y: auto; /* scrollbar if too long */
	margin-top: 5px;
	background: #fff;
	border: 1px solid #ccc;
	border-radius: 6px;
	padding-left: 10px;
	z-index: 10;
	box-shadow: 0px 4px 8px rgba(0, 0, 0, 0.1);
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

.dropdown {
	position: relative;
}

/* year filter */
</style>
</head>

<body>
	<jsp:include page="applicationHeader.jsp"></jsp:include>

	<!-- card section start -->

	<div class="card-container">

		<div class="card-container" id="card-section">
			<div class="filter-btn" onclick="toggleFilterSidebar()">
				<i class="fa-solid fa-sliders"></i> Filter
			</div>
			<!-- card1 -->
			<div class="row px-3 pt-3">
				<div class="col-lg-3 col-md-6 col-12 mb-4"
					style="display: flex; justify-content: center">
					<div class="card">

						<div>
							<img src="assets/banner1.jpg" alt="Bike" id="bikeImage" />
						</div>

						<div
							style="height: 1px; width: 100%; background-color: #a9a9a9; margin-top: 20px;"></div>
					</div>
				</div>
			</div>
		</div>
		<!-- card6 -->
	</div>



	<!-- card section end -->

	<!-- filter code end -->
	<jsp:include page="applicationFooter.jsp"></jsp:include>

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
			<input type="range" min="1000" max="100000" value="50000"
				class="form-range" id="priceRange">
			<div class="price-label" id="priceLabel">Rs. 50,000</div>




			<div class="filter-box">
				<div class="dropdown">
					<button type="button" class="dropdown-btn">
						Brand <i class="fa-solid fa-chevron-down"></i>
					</button>
					<div class="dropdown-content" id="brandDropdown">
						<!-- Brands will be loaded here -->
					</div>
				</div>
			</div>


			<div class="filter-box">
				<div class="dropdown">
					<button type="button" class="dropdown-btn">
						Model <i class="fa-solid fa-chevron-down"></i>
					</button>
					<div class="dropdown-content" id="modelDropdown">
						<!-- Models will be loaded here -->
					</div>
				</div>
			</div>



			<div>

				 <div class="pt-3">
					<p class="m-0">Purchase year</p>
					<div class="d-flex gap-3 mt-2">
						<div>
							<p class="m-0" style="font-weight: 400">From Year</p>
							<input type="text" id="yearPicker" class="form-control mt-1"
								placeholder="Select Year">
						</div>

						<div>
							<p class="m-0" style="font-weight: 400">To year</p>
							<input type="text" id="yearToPicker" class="form-control mt-1"
								placeholder="Select Year">
						</div>
					</div>

				</div>






				<!-- Fuel -->
				<p>Fuel Type</p>
				<div>
					<label><input type="checkbox" class="fuel-checkbox"
						value="Petrol"> Petrol</label><br> <label class="mt-2"><input
						type="checkbox" class="fuel-checkbox" value="Electric(EV)">
						Electric(EV)</label><br>
				</div>

				<!-- Owner -->
				<p>No. of Owner</p>
				<div>
					<div class="d-flex justify-content-between">
						<div>
							<label> <input type="checkbox" class="owner-checkbox"
								value="1st Owner"> 1st Owner
							</label>
						</div>
						<div>
							<label><input type="checkbox" class="owner-checkbox"
								value="2nd Owner"> 2nd Owner </label>
						</div>
					</div>
					<div class="d-flex justify-content-between mt-2">
						<div>
							<label> <input type="checkbox" class="owner-checkbox"
								value="3rd Owner"> 3rd Owner
							</label>
						</div>
						<div>
							<label><input type="checkbox" class="owner-checkbox"
								value="Other"> Other </label>
						</div>

					</div>
				</div>

				<div class="filter-footer">
					<button class="apply-filter-btn" id="applyFilterBtn">Apply
						Filter</button>
				</div>
			</div>
			<%--  <jsp:include page="applicationFooter.jsp"></jsp:include> --%>
		</div>


		<script
			src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.bundle.min.js"
			integrity="sha384-kenU1KFdBIe4zVF0s0G1M5b4hcpxyD9F7jL+jjXkk+Q2h455rYXK/7HAuoJl+0I4"
			crossorigin="anonymous">
        </script>
		<script src="js/script.js"></script>
		<script src="js/applicationBuyBike.js"></script>


		<script>
    const priceRange = document.getElementById('priceRange');
        const priceLabel = document.getElementById('priceLabel');

        function formatPrice(price) {
            // Convert number to Indian currency format
            return new Intl.NumberFormat('en-IN', {
                style: 'currency',
                currency: 'INR',
                minimumFractionDigits: 0,
                maximumFractionDigits: 0
            }).format(price);
        }

        function updatePrice() {
            const value = parseInt(priceRange.value);
            priceLabel.textContent = formatPrice(value);
            
            // Add animation effect
            priceLabel.classList.add('updating');
            setTimeout(() => {
                priceLabel.classList.remove('updating');
            }, 300);
        }

        // Update price on slider input (real-time)
        priceRange.addEventListener('input', updatePrice);
        
        // Also update on change (for accessibility)
        priceRange.addEventListener('change', updatePrice);
        
        // Initialize with formatted price
        updatePrice();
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

		<script>
        document.querySelectorAll(".dropdown-btn").forEach(btn => {
        	  btn.addEventListener("click", function () {
        	    // Close all other dropdowns
        	    document.querySelectorAll(".dropdown").forEach(d => {
        	      if (d !== this.parentElement) d.classList.remove("show");
        	    });
        	    // Toggle current dropdown
        	    this.parentElement.classList.toggle("show");
        	  });
        	});

        	// Close dropdown if clicked outside
        	document.addEventListener("click", function (e) {
        	  if (!e.target.closest(".dropdown")) {
        	    document.querySelectorAll(".dropdown").forEach(d => d.classList.remove("show"));
        	  }
        	});

        </script>

		<!-- jQuery -->
		<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
		<!-- Bootstrap JS -->
		<script
			src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
		<!-- Bootstrap Datepicker JS -->
		<script
			src="https://cdnjs.cloudflare.com/ajax/libs/bootstrap-datepicker/1.9.0/js/bootstrap-datepicker.min.js"></script>

		<script>
  $(document).ready(function() {
    $('#yearPicker').datepicker({
      format: "yyyy",
      viewMode: "years",
      minViewMode: "years",
      autoclose: true
    });
  });
</script>



		<script>
  $(document).ready(function() {
    $('#yearToPicker').datepicker({
      format: "yyyy",
      viewMode: "years",
      minViewMode: "years",
      autoclose: true
    });
  });
</script>

<script>
document.getElementById("applyFilterBtn").addEventListener("click", function () {
    // Close the sidebar after applying filter
    toggleFilterSidebar();
  });
</script>
</script>
</body>

</html>