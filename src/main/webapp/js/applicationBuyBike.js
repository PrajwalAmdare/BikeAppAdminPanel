document.addEventListener("DOMContentLoaded", function () {
	const API_URL = "http://localhost:8080/getAllUserData";
	const IMAGE_BASE_PATH = "http://localhost:8080/uploads/";

	let allBikes = [];

	// Load bikes once on page load
	fetch(API_URL)
		.then(response => response.json())
		.then(data => {
			const bikes = [];

			data.forEach(user => {
				if (!user.favoriteBikes || user.favoriteBikes.length === 0) return;

				user.favoriteBikes.forEach(fav => {
					const bike = fav.addbike;
					if (bike) {
						bikes.push(bike);
					}
				});
			});

			allBikes = bikes; // Save all bikes in global array
			renderBikes(allBikes); // Initial render
		})
		.catch(error => {
			console.error("Error loading bikes:", error);
			document.getElementById("bikeContainer").innerHTML = "<p>Error loading data.</p>";
		});

	// Function to render bikes to the page
	function renderBikes(bikes) {
		const container = document.getElementById("bikeContainer");
		container.innerHTML = "";

		if (!Array.isArray(bikes) || bikes.length === 0) {
			container.innerHTML = "<p>No bikes found.</p>";
			return;
		}

		bikes.forEach(bike => {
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
				</div>`;
			container.insertAdjacentHTML("beforeend", card);
		});
	}

	// Click handler for Apply Filters
	document.getElementById("applyFiltersBtn").addEventListener("click", function () {
		const selectedBrands = [...document.querySelectorAll('input[type="checkbox"]:checked')]
			.filter(cb => ["Bajaj", "Hero", "Honda", "JAWA", "KTM", "Piaggio", "TVS", "Suzuki", "Yamaha", "OLA"].includes(cb.value))
			.map(cb => cb.value);

		const selectedFuels = [...document.querySelectorAll('input[type="checkbox"]:checked')]
			.filter(cb => cb.value === "Petrol" || cb.value === "Electric(EV)")
			.map(cb => cb.value);

		const selectedOwners = [...document.querySelectorAll('input[type="checkbox"]:checked')]
			.filter(cb => ["1st owner", "2nd owner", "3rd owner", "Other"].includes(cb.value))
			.map(cb => cb.value);

		const minPrice = parseInt(document.querySelector(".min_val").value);
		const maxPrice = parseInt(document.querySelector(".max_val").value);

		const filtered = allBikes.filter(bike => {
			const price = parseInt(bike.price || 0);
			const brandMatch = selectedBrands.length === 0 || selectedBrands.includes(bike.brand);
			const fuelMatch = selectedFuels.length === 0 || selectedFuels.includes(bike.fuel);
			const ownerMatch = selectedOwners.length === 0 || selectedOwners.includes(bike.noOfOwner);
			const priceMatch = price >= minPrice && price <= maxPrice;

			return brandMatch && fuelMatch && ownerMatch && priceMatch;
		});

		renderBikes(filtered);
	});
});
