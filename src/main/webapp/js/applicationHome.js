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
            renderBikes(allBikes);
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
                <div class="card">
                    <div class="image-wrapper">
                        <i class="fa-solid fa-heart heart-icon"></i>
                    </div>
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
                                <p style="font-weight:700; text-decoration:underline;">Check EMI</p>
                            </div>
                            <div class="price-details">
                                <img src="assets/maps.png" alt="Location" style="width:16px; height:16px; margin:0;" />
                                <p style="color:#777; font-size:14px;">${bike.location || 'Unknown'}</p>
                            </div>
                        </div>

                        <div class="card-actions" 
                             style="margin-top:20px; display:flex; justify-content:space-between; align-items:center;">
                            <button class="book-btn"
                                style="padding:10px 15px; background-color:rgb(0,0,125); color:white; border:none; border-radius:5px; cursor:pointer; font-weight:600;">
                                Book Test Drive
                            </button>
                            <button class="contact-btn"
                                style="padding:10px 15px; background-color:rgb(0,0,125); color:white; border:none; border-radius:5px; cursor:pointer; font-weight:600;">
                                Contact Us
                            </button>
                        </div>

                        <!-- Contact Box -->
                        <div class="contact-box">
                            <p>Contact Us</p>
                            <div style="display:flex; align-items:center; gap:10px;">
                                <img src="assets/telephone2.png" style="width:16px; height:16px;">
                                <p style="font-size:14px; font-weight:400;">9876543210</p>
                            </div>
                            <div style="text-align:end; cursor:pointer;" class="closeBox">
                                <p style="color:blue;">Close</p>
                            </div>
                        </div>

                        <!-- Test Drive Box -->
                        <div class="contact-box-test">
                            <p>Test Drive</p>
                            <input type="number" placeholder="Enter mobile no"
                                style="width:100%; padding:8px; margin:8px 0; border:1px solid #ccc; border-radius:4px;" />
                            <div style="display:flex; justify-content:end; margin-top:12px; gap:12px;">
                                <p class="cancelTest"
                                   style="margin:0; font-weight:400; cursor:pointer; text-transform:uppercase; font-size:14px">Cancel</p>
                                <p style="margin:0; font-weight:400; cursor:pointer; text-transform:uppercase; font-size:14px">Ok</p>
                            </div>
                        </div>
                    </div>
                </div>
            `;

            // Add interactivity for each card
            const contactBtn = card.querySelector(".contact-btn");
            const bookBtn = card.querySelector(".book-btn");
            const contactBox = card.querySelector(".contact-box");
            const testDriveBox = card.querySelector(".contact-box-test");
            const closeBox = card.querySelector(".closeBox");
            const cancelTest = card.querySelector(".cancelTest");

            contactBtn.addEventListener("click", () => {
                contactBox.style.display = "block";
                testDriveBox.style.display = "none";
            });

            bookBtn.addEventListener("click", () => {
                testDriveBox.style.display = "block";
                contactBox.style.display = "none";
            });

            closeBox.addEventListener("click", () => {
                contactBox.style.display = "none";
            });

            cancelTest.addEventListener("click", () => {
                testDriveBox.style.display = "none";
            });

            container.appendChild(card);
        });
    }
});
