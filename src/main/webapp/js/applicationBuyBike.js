document.addEventListener("DOMContentLoaded", function() {
	const API_URL = "getAllUserData";
	const IMAGE_BASE_PATH = "uploads/";
	let allBikes = []; // all bikes from backend

	const brandDropdown = document.getElementById("brandDropdown");
	const modelDropdown = document.getElementById("modelDropdown");
	const applyFilterBtn = document.getElementById("applyFilterBtn");

	const priceRange = document.getElementById("priceRange");
	const priceLabel = document.getElementById("priceLabel");

	// ✅ Update price label live
	priceRange.addEventListener("input", function() {
		priceLabel.textContent = `Rs. ${this.value}`;
	});

	// 🔹 Load bikes once
	fetch(API_URL)
		.then((response) => response.json())
		.then((data) => {
			data.forEach((user) => {
				if (user.bikes) {
					user.bikes.forEach((bike) => {
						allBikes.push(bike);
					});
				}
			});
			renderBikes(allBikes); // show all initially
		})
		.catch((error) => {
			console.error("Error loading bikes:", error);
			document.querySelector(".row").innerHTML =
				"<p>Error loading data.</p>";
		});

	// 🔹 Render bikes into cards
	function renderBikes(bikes) {
		const container = document.querySelector(".row");
		container.innerHTML = "";

		if (!bikes.length) {
			container.innerHTML = "<p>No bikes found.</p>";
			return;
		}

		bikes.forEach((bike) => {
			const card = document.createElement("div");
			card.classList.add("col-lg-3", "col-md-6", "col-12", "mb-4");

			card.innerHTML = `
               
                <div class="card card-clickable" style="background-color:#f5f5f5; border-radius:16px; box-shadow:0 2px 8px rgba(0,0,0,0.1);">
                
                    <div>
                        <img src="${IMAGE_BASE_PATH}${bike.bike1imageName || "assets/banner1.jpg"}" 
                             alt="${bike.models}" />
                    </div>

                    <div style="height:1px; width:100%; background-color:#a9a9a9; margin-top:20px;"></div>

                    <div class="card-content">
                        <div>
                            <p class="card-title">${bike.year || ""} ${bike.brand || ""} ${bike.models || ""}</p>
                            <p class="card-sub-title">6 Month Warranty | 1 Service Free for 8 months</p>
                        </div>

                        <div class="card-details">
                            <p>${bike.drivenKms || "0"} km</p>
                            <p>${bike.fuel || "N/A"}</p>
                            <p>${bike.noOfOwner || "N/A"} </p>
                        </div>

                        <div class="price-location">
                            <div class="price-details">
                                <p style="color:#ff8c00; font-weight:700; font-size:18px;">&#8377; ${bike.price || "0"}</p>
                                <span class="emi-btn" style="color:#000000; font-weight:700; text-decoration:underline; font-size:14px; cursor:pointer;"> Check EMI</span>
                            </div>
                            <div class="price-details">
                                <img src="assets/maps.png" alt="Location" style="width:16px; height:16px; margin:0;" />
                                <p style="color:#777; font-size:14px;">${bike.location || "Unknown"}</p>
                            </div>
                        </div>

                        <div class="card-actions" 
                             style="margin-top:20px; display:flex; justify-content:space-between; align-items:center;">
                            <a href="javascript:void(0);" 
                               class="book-btn"
                               style="padding:10px 15px; background-color:rgb(0,0,125); color:white; border:none; border-radius:5px; cursor:pointer; font-weight:600; text-decoration:none; text-align:center;">
                               Book Test Drive
                            </a>
                            <a href="javascript:void(0);" 
                               class="contact-btn"
                               style="padding:10px 15px; background-color:rgb(0,0,125); color:white; border:none; border-radius:5px; cursor:pointer; font-weight:600; text-decoration:none; text-align:center;">
                               Contact Us
                            </a>
                        </div>
                    </div>
                </div>
            `;

			// 👉 Card click for details (ignore button clicks)
			card.querySelector(".card").addEventListener("click", function(e) {
				if (
					e.target.classList.contains("book-btn") ||
					e.target.classList.contains("contact-btn")||
					e.target.classList.contains("emi-btn")
				) {
					// button clicks handled separately
					e.stopPropagation();
					e.preventDefault();
					openStorePopup();
					return;
				}
				// otherwise → open details page
				window.location.href =
					"bikeDetails?bikeId=" + bike.id;
			});

			container.appendChild(card);
		});
	}

	// 🔹 Popup functions
	function openStorePopup() {
		// avoid duplicate popups
		if (document.getElementById("storePopup")) return;

		const popupHtml = `
        <div id="storePopup" style="
            position:fixed; top:0; left:0; width:100%; height:100%;
            background:rgba(0,0,0,0.6); display:flex; justify-content:center; align-items:center; z-index:9999;">
            <div style="background:#fff; padding:20px; border-radius:10px; text-align:center; width:300px;">
                <h5 style="margin-bottom:15px;">Choose Store</h5>
                <button onclick="goToPlayStore()" style="margin:5px; padding:10px 20px; background:rgb(0,0,125); color:white; border:none; border-radius:5px; cursor:pointer;"><img src="./assets/playstore.png" alt="" style="width: 25px; height: 29px; margin: 0;"/></button>
                <button onclick="comingSoon()" style="margin:5px; padding:10px 20px; background:gray; color:white; border:none; border-radius:5px; cursor:pointer;"><img src="./assets/apple.png" alt="" style="width: 25px; height: 29px; margin: 0;"/></button>
                <div style="margin-top:15px;">
                    <button onclick="closeStorePopup()" style="background:none; border:none; color:red; cursor:pointer;">Close</button>
                </div>
            </div>
        </div>
    `;
		document.body.insertAdjacentHTML("beforeend", popupHtml);
	}

	function closeStorePopup() {
		const popup = document.getElementById("storePopup");
		if (popup) popup.remove();
	}

	// 👇 make it global
	window.closeStorePopup = closeStorePopup;


	window.goToPlayStore = function() {
		window.open(
			"https://play.google.com/store/apps/details?id=com.userapp.RightChoice",
			"_blank"
		);
		closeStorePopup();
	};

	window.comingSoon = function() {
		alert("Coming soon on iOS Store 🚀");
		closeStorePopup();
	};

	// 🔹 Load brands dynamically
	fetch("getAllBrand")
		.then((response) => response.json())
		.then((result) => {
			if (result.status === "success" && Array.isArray(result.data)) {
				const uniqueBrands = [
					...new Set(
						result.data
							.map((item) => item.brand && item.brand.trim())
							.filter((b) => b)
					),
				];

				brandDropdown.innerHTML = "";
				uniqueBrands.forEach((brand) => {
					const label = document.createElement("label");
					label.innerHTML = `<input type="checkbox" class="brand-checkbox" value="${brand}"> ${brand}`;
					brandDropdown.appendChild(label);
					brandDropdown.appendChild(document.createElement("br"));
				});

				// Attach listeners
				document.querySelectorAll(".brand-checkbox").forEach((cb) => {
					cb.addEventListener("change", handleBrandSelection);
				});
			}
		});

	// 🔹 Handle multi-brand -> models
	function handleBrandSelection() {
		const selectedBrands = Array.from(
			document.querySelectorAll(".brand-checkbox:checked")
		).map((cb) => cb.value);

		if (selectedBrands.length === 0) {
			modelDropdown.innerHTML = "<p>Select a brand first</p>";
			return;
		}

		modelDropdown.innerHTML = "<p>Loading models...</p>";

		Promise.all(
			selectedBrands.map((brand) =>
				fetch(`getModelByBrand?brand=${encodeURIComponent(brand)}`)
					.then((res) => res.json())
					.then((data) => ({ brand, models: data.allModel || [] }))
			)
		).then((results) => {
			modelDropdown.innerHTML = "";
			results.forEach(({ brand, models }) => {
				if (models.length > 0) {
					const brandTitle = document.createElement("p");
					brandTitle.style.fontWeight = "600";
					brandTitle.textContent = brand;
					modelDropdown.appendChild(brandTitle);

					models.forEach((model) => {
						const label = document.createElement("label");
						label.innerHTML = `<input type="checkbox" class="model-checkbox" value="${model}"> ${model}`;
						modelDropdown.appendChild(label);
						modelDropdown.appendChild(document.createElement("br"));
					});
				}
			});
		});
	}

	// 🔹 Apply Filter Button
	applyFilterBtn.addEventListener("click", function() {
		const price = parseInt(priceRange.value);

		const selectedBrands = Array.from(
			document.querySelectorAll(".brand-checkbox:checked")
		).map((cb) => cb.value);

		const selectedModels = Array.from(
			document.querySelectorAll(".model-checkbox:checked")
		).map((cb) => cb.value);

		const selectedFuels = Array.from(
			document.querySelectorAll(".fuel-checkbox:checked")
		).map((cb) => cb.value);

		const selectedOwners = Array.from(
			document.querySelectorAll(".owner-checkbox:checked")
		).map((cb) => cb.value);

		// ✅ Get purchase year range values
		const fromYear =
			parseInt(document.getElementById("yearPicker").value) || null;
		const toYear =
			parseInt(document.getElementById("yearToPicker").value) || null;

		const filtered = allBikes.filter((bike) => {
			// ✅ Price clean & parse
			let bikePrice = (bike.price || "0").toString().replace(/[^\d]/g, "");
			bikePrice = parseInt(bikePrice) || 0;

			// ✅ Normalize fields
			const brand = (bike.brand || "").toLowerCase();
			const model = (bike.models || "").toLowerCase();
			const fuel = (bike.fuel || "").toLowerCase();
			const owner = (bike.noOfOwner || "").toLowerCase();

			// ✅ Clean year
			const bikeYear =
				parseInt(
					(bike.year || "").toString().replace(/[^\d]/g, "").trim()
				) || null;

			// ✅ Check conditions
			const priceOk = !price || bikePrice <= price;
			const brandOk =
				selectedBrands.length === 0 ||
				selectedBrands.some((b) => b.toLowerCase() === brand);
			const modelOk =
				selectedModels.length === 0 ||
				selectedModels.some((m) => m.toLowerCase() === model);
			const fuelOk =
				selectedFuels.length === 0 ||
				selectedFuels.some((f) => f.toLowerCase() === fuel);
			const ownerOk =
				selectedOwners.length === 0 ||
				selectedOwners.some((o) => o.toLowerCase() === owner);

			// ✅ Year filter (inclusive)
			const yearOk =
				(!fromYear || (bikeYear !== null && bikeYear >= fromYear)) &&
				(!toYear || (bikeYear !== null && bikeYear <= toYear));

			return priceOk && brandOk && modelOk && fuelOk && ownerOk && yearOk;
		});

		renderBikes(filtered);
	});

	// 🔹 Search filter
	document
		.getElementById("bikeSearchInput")
		.addEventListener("input", function() {
			const query = this.value.toLowerCase().trim();
			if (query === "") {
				renderBikes(allBikes);
				return;
			}
			const filtered = allBikes.filter((bike) => {
				const brand = (bike.brand || "").toLowerCase();
				const model = (bike.models || "").toLowerCase();
				const year = (bike.year || "").toString();
				return (
					brand.includes(query) ||
					model.includes(query) ||
					year.includes(query)
				);
			});
			renderBikes(filtered);
		});

	// 🔹 Reset Filter Button
	document.getElementById("applyResetBtn").addEventListener("click", function() {
		// Reset price range
		priceRange.value = 50000; // default
		priceLabel.textContent = `Rs. ${priceRange.value}`;

		// Reset brand checkboxes
		document.querySelectorAll(".brand-checkbox").forEach(cb => cb.checked = false);

		// Reset model checkboxes
		document.querySelectorAll(".model-checkbox").forEach(cb => cb.checked = false);

		// Reset fuel type
		document.querySelectorAll(".fuel-checkbox").forEach(cb => cb.checked = false);

		// Reset owner checkboxes
		document.querySelectorAll(".owner-checkbox").forEach(cb => cb.checked = false);

		// Reset purchase years
		document.getElementById("yearPicker").value = "";
		document.getElementById("yearToPicker").value = "";

		// Reset search box
		const searchInput = document.getElementById("bikeSearchInput");
		if (searchInput) searchInput.value = "";

		// Render all bikes again
		renderBikes(allBikes);

		// Optionally close sidebar after reset
		toggleFilterSidebar();
	});
});
