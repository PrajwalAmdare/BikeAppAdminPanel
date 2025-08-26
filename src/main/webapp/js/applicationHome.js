document.addEventListener("DOMContentLoaded", function() {
	const API_URL = "getAllUserData"; // your endpoint
	const IMAGE_BASE_PATH = "uploads/"; // keep a slash at end
	let allBikes = [];

	// Load initial data
	fetch(API_URL)
		.then(response => response.json())
		.then(data => {
			data.forEach(user => {
				if (user.bikes) {
					user.bikes.forEach(bike => {
						allBikes.push(bike);
					});
				}
			});
			renderBikes(allBikes); // Initial render
		})
		.catch(error => {
			console.error("Error loading bikes:", error);
			document.getElementById("bikeContainer").innerHTML = "<p>Error loading data.</p>";
		});

	// Render function with lazy loading
	function renderBikes(bikes) {
		const container = document.getElementById("bikeContainer");
		container.innerHTML = "";

		if (!bikes.length) {
			container.innerHTML = "<p>No bikes found.</p>";
			return;
		}

		bikes.forEach(bike => {
			const card = `
        <div class="col-lg-3 col-md-6 col-12 mb-4">
          <div class="cards">
            <img src="${IMAGE_BASE_PATH}${bike.bike1imageName}" 
                 alt="${bike.models}" 
                 class="w-100 img-fluid"
                 style="border-radius: 7px; height:200px; object-fit:cover;" 
                 loading="lazy">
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
              <button class="btn" style="background-color: #1c37d9; color: white;" onclick="markSold(${bike.id})">
                Mark Sold
              </button>
              <button class="btn" 
        style="background-color: #1c37d9; color: white;" 
        onclick="window.location.href='bikeDetailsApplication?id=${bike.id}'">
  Details
</button>

            </div>
          </div>
        </div>`;
			container.insertAdjacentHTML("beforeend", card);
		});
	}
});
