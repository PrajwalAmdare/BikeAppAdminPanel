document.addEventListener("DOMContentLoaded", function () {
  const API_URL = "http://localhost:8080/getAllBikesData"; 
  const IMAGE_BASE_PATH = "http://localhost:8080/uploads/";
  const MAX_BIKES = 8; // How many recent bikes to show

  fetch(API_URL)
    .then(response => response.json())
    .then(data => {
      const bikes = (data.data || []).slice(0, MAX_BIKES);
      const container = document.getElementById("recentBikesContainer");
      container.innerHTML = "";
      if (!bikes.length) {
        container.innerHTML = "<p>No bikes found.</p>";
        return;
      }
      bikes.forEach(bike => {
        const imageUrl = bike.bike1imageName
          ? (IMAGE_BASE_PATH + bike.bike1imageName)
          : "assets/default_bike.jpg"; // path to your placeholder
        const card = `
          <div class="col-lg-3 col-md-6 col-12 mb-4">
            <div class="cards">
              <img src="${imageUrl}" alt="${bike.models || ''}"
                   class="w-100 img-fluid" style="border-radius: 7px; height:200px; object-fit:cover;" loading="lazy">
              <div class="cards-content">
                <div class="w-50">
                  <h5>${bike.brand || ''} ${bike.models || ''} ${bike.veriant || ''}</h5>
                </div>
                <div class="price-div">
                  <p style="color: #FFAC1C; font-weight: 600;">&#8377; ${bike.price || 'N/A'} /-</p>
                </div>
              </div>
              <div class="desc">
                <p>${bike.drivenKms || '0'} km</p>
                <p>${bike.fuel || 'N/A'}</p>
                <p>${bike.noOfOwner || 'N/A'} Owner</p>
                <p>Location: ${bike.location || 'Unknown'}</p>
              </div>
              <div class="btn-div">
                <i class="fa-solid fa-trash" style="color: #f82f08;"></i>
                <button class="btn" style="background-color: #1c37d9; color: white;">Mark Sold</button>
              </div>
            </div>
          </div>`;
        container.insertAdjacentHTML("beforeend", card);
      });
    })
    .catch(error => {
      document.getElementById("recentBikesContainer").innerHTML = "<p>Error fetching recent bikes.</p>";
      console.error("Error fetching bikes:", error);
    });
});
