/*const minSlider = document.querySelector('.min_val');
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
window.addEventListener("DOMContentLoaded", loadBikes);*/

document.addEventListener("DOMContentLoaded", function() {
	const API_URL = "http://localhost:8080/getAllUserData";
	const IMAGE_BASE_PATH = "http://localhost:8080/uploads/";

	fetch(API_URL)
		.then(response => response.json())
		.then(data => {
			const container = document.getElementById("bikeContainer");
			container.innerHTML = ""; // Clear previous content

			if (!Array.isArray(data) || data.length === 0) {
				container.innerHTML = "<p>No user data available.</p>";
				return;
			}

			data.forEach(user => {
				if (!user.favoriteBikes || user.favoriteBikes.length === 0) return;

				user.favoriteBikes.forEach(fav => {
					const bike = fav.addbike;
					if (!bike) return;

					// You can apply filter logic here if needed, like only "Available" bikes
					const card = `
						<div class="col-lg-3 col-md-6 col-12 mb-4">
							<div class="cards">
								<img src="${IMAGE_BASE_PATH + bike.bike1imageName}" alt="${bike.models}" class="w-100 img-fluid" style="border-radius: 7px; height:200px; object-fit:cover;">

								<div class="cards-content d-flex justify-content-between">
									<div class="w-75">
										<h5>${bike.brand} ${bike.models} ${bike.veriant || ''}</h5>
									</div>
									<div class="price-div">
										<p style="color: #FFAC1C; font-weight: 600;">&#8377; ${bike.price} /-</p>
									</div>
								</div>

								<div class="desc">
									<p>${bike.drivenKms || '0'} km</p>
									<p>${bike.fuel || 'N/A'}</p>
									<p>${bike.noOfOwner || 'N/A'} Owner</p>
									<p>Location: ${bike.location || 'Unknown'}</p>
								</div>

								<div class="btn-div d-flex justify-content-between">
									<i class="fa-solid fa-trash" style="color: #f82f08;" onclick="deleteBike(${bike.id})"></i>
									<button class="btn" style="background-color: #1c37d9; color: white;" onclick="markSold(${bike.id})">
										Mark Sold
									</button>
								</div>
							</div>
						</div>	
					`;

					container.insertAdjacentHTML("beforeend", card);
				});
			});
		})
		.catch(error => {
			console.error("Error loading bikes:", error);
			document.getElementById("bikeContainer").innerHTML = "<p>Error loading data.</p>";
		});
});

