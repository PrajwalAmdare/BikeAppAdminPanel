document.addEventListener("DOMContentLoaded", function() {
	const IMAGE_BASE_PATH = "uploads/";

	// ✅ Get bikeId from query string (?bikeId=151)
	const urlParams = new URLSearchParams(window.location.search);
	const bikeId = urlParams.get("bikeId");

	if (!bikeId) {
		console.error("❌ No valid bikeId found in URL");
		document.getElementById("bikeDetailsContainer").innerHTML = "<p>Invalid bike ID.</p>";
		return;
	}

	// Fetch bike data by ID
	fetch(`getBikeDataBybikeId?bikeId=${bikeId}`)
		.then(response => {
			if (!response.ok) throw new Error("Bike not found");
			return response.json();
		})
		.then(data => {
			const bike = data.bikeData;
			if (!bike) {
				document.getElementById("bikeDetailsContainer").innerHTML = "<p>Bike details not available.</p>";
				return;
			}

			// =======================
			// 📌 Replace Images
			// =======================
			const images = [
				bike.bike1imageName,
				bike.bike2imageName,
				bike.bike3imageName,
				bike.bike4imageName
			].filter(img => img);

			if (images.length > 0) {
				// Main Image
				document.getElementById("image1").src = IMAGE_BASE_PATH + images[0];

				// Thumbnails
				if (images[0]) document.getElementById("image2").src = IMAGE_BASE_PATH + images[0];
				if (images[1]) document.getElementById("image3").src = IMAGE_BASE_PATH + images[1];
				if (images[2]) document.getElementById("image4").src = IMAGE_BASE_PATH + images[2];
				if (images[3]) document.getElementById("image5").src = IMAGE_BASE_PATH + images[3];
			}

			// =======================
			// 📌 Replace Bike Details
			// =======================
		/*	document.querySelector("h1.h2").textContent = `${bike.brand || ''} ${bike.models || ''}`;
			document.querySelector(".h4").textContent = `\u20B9${bike.price || 0}`;*/


			// =======================
			// 📌 Replace Bike Details
			// =======================
			document.getElementById("bikeTitle").textContent = `${bike.brand || ''} ${bike.models || ''}`;
			document.getElementById("bikePrice").textContent = `\u20B9 ${bike.price || 0}`;


			document.getElementById("regYear").textContent = bike.year || "N/A";
			document.getElementById("brand").textContent = bike.brand || "N/A";
			document.getElementById("model").textContent = bike.models || "N/A";
			document.getElementById("kmsDriven").textContent = bike.drivenKms ? `${bike.drivenKms} Km` : "N/A";
			document.getElementById("fuelType").textContent = bike.fuel || "N/A";
			document.getElementById("ownership").textContent = bike.noOfOwner || "N/A";
			document.getElementById("insurance").textContent = bike.insurance || "N/A";


			// =======================
			// 📌 Thumbnail click event (already exists, but now dynamic)
			// =======================
			document.querySelectorAll(".img-thumbnail").forEach(thumb => {
				thumb.addEventListener("click", function() {
					document.getElementById("image1").src = this.src;
				});
			});
		})
		.catch(error => {
			console.error("❌ Error fetching bike details:", error);
			document.getElementById("bikeDetailsContainer").innerHTML = "<p>Bike Details .</p>";
		});
});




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

