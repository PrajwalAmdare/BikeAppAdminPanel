document.addEventListener("DOMContentLoaded", function () {
    const API_URL = "getAllUserData"; // your endpoint
    const IMAGE_BASE_PATH = "uploads/"; // keep slash at end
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
            // 👇 Show only first 4 bikes
            renderBikes(allBikes.slice(0, 4));
        })
        .catch(error => {
            console.error("Error loading bikes:", error);
            document.querySelector(".row").innerHTML = "<p>Error loading data.</p>";
        });

    // Render bikes into JSP card layout
    function renderBikes(bikes) {
        const container = document.querySelector(".row");
        container.innerHTML = ""; // clear old

        if (!bikes.length) {
            container.innerHTML = "<p>No bikes found.</p>";
            return;
        }

        bikes.forEach(bike => {
            const card = document.createElement("div");
            card.classList.add("col-lg-3", "col-md-6", "col-12", "mb-4");

            card.innerHTML = `
                <div class="card card-clickable" style="background-color:#f5f5f5; border-radius:16px; box-shadow:0 2px 8px rgba(0,0,0,0.1);">
                    <div>
                        <img src="${IMAGE_BASE_PATH}${bike.bike1imageName || 'assets/banner1.jpg'}" 
                             alt="${bike.models}" />
                    </div>

                    <div style="height:1px; width:100%; background-color:#a9a9a9; margin-top:20px;"></div>

                    <div class="card-content">
                        <div>
                            <p class="card-title">${bike.year || ''} ${bike.brand || ''} ${bike.models || ''}</p>
                            <p class="card-sub-title">6 Month Warranty | 1 Service Free for 8 months</p>
                        </div>

                        <div class="card-details">
                            <p>${bike.drivenKms || '0'} km</p>
                            <p>${bike.fuel || 'N/A'}</p>
                            <p>${bike.noOfOwner || 'N/A'} Owner</p>
                        </div>

                        <div class="price-location">
                            <div class="price-details">
                                <p style="color:#ff8c00; font-weight:700; font-size:18px;">&#8377; ${bike.price || '0'}</p>
                                <span style="color:#000000; font-weight:700; text-decoration:underline; font-size:14px; cursor:pointer;">Check EMI</span>
                            </div>
                            <div class="price-details">
                                <img src="assets/maps.png" alt="Location" style="width:16px; height:16px; margin:0;" />
                                <p style="color:#777; font-size:14px;">${bike.location || 'Unknown'}</p>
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

            container.appendChild(card);

            // ✅ Card click → go to details page
            card.querySelector(".card-clickable").addEventListener("click", function (e) {
                if (
                    e.target.classList.contains("book-btn") ||
                    e.target.classList.contains("contact-btn")
                ) {
                    return; // ignore clicks on buttons
                }
                window.location.href = "bikeDetailsApplication?bikeId=" + bike.id;
            });

            // ✅ Button clicks → open popup
            card.querySelector(".book-btn").addEventListener("click", function (e) {
                e.stopPropagation();
                openStorePopup();
            });

            card.querySelector(".contact-btn").addEventListener("click", function (e) {
                e.stopPropagation();
                openStorePopup();
            });
        });
    }

    // 👇 ADD SEARCH FILTER HERE
    document.getElementById("bikeSearchInput").addEventListener("input", function () {
        const query = this.value.toLowerCase().trim();

        if (query === "") {
            renderBikes(allBikes); // show all bikes again
            return;
        }

        const filtered = allBikes.filter(bike => {
            const brand = (bike.brand || "").toLowerCase();
            const model = (bike.models || "").toLowerCase();
            const lcn = (bike.location || "").toLowerCase();
            const year = (bike.year || "").toString();

            return brand.includes(query) || model.includes(query) || lcn.includes(query) || year.includes(query);
        });

        renderBikes(filtered);
    });
}); // DOMContentLoaded ends


/* ---------- POPUP FUNCTIONS ---------- */
function openStorePopup() {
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

function goToPlayStore() {
    window.open("https://play.google.com/store/apps/details?id=com.userapp.RightChoice", "_blank");
    closeStorePopup();
}

function comingSoon() {
    alert("Coming soon on iOS Store 🚀");
    closeStorePopup();
}
