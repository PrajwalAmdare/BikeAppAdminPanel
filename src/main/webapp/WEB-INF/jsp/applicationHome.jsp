<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8" />
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<meta name="viewport" content="width=device-width, initial-scale=1.0" />
<title>Bike Card</title>
<style>
* {
	box-sizing: border-box;
}

body {
	/* background-color: #f8f9fa; */
	font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
}

.card {
	width: 300px;
	min-height: 450px;
	background-color: #f9f9f9;
	border-radius: 10px;
	box-shadow: 0 1px 3px rgba(0, 0, 0.4, 0.4);
	overflow: hidden;
	margin: 20px;
	padding: 14px;
	position: relative;
}

.card img {
	width: 100%;
	height: 160px;
	object-fit: cover;
	display: block;
	margin-top: 10px;
}

.image-wrapper {
	position: relative;
	text-align: end;
}

.heart-icon {
	font-size: 24px;
	background-color: none;
	color: rgb(174, 174, 174);
	cursor: pointer;
	transition: color 0.3s ease;
}

.heart-icon:hover {
	color: red;
}

.card-content {
	padding: 15px 0px;
}

.card-title {
	font-size: 20px;
	font-weight: 600;
	margin: 0;
}

.card-sub-title {
	font-size: 14px;
	color: #777;
	margin: 0;
	text-transform: uppercase;
	margin-top: 5px;
	line-height: 22px;
}

.card-details {
	display: flex;
	margin-top: 10px;
	gap: 10px;
}

.card-details p {
	margin: 0;
	border: 1px solid #ccc;
	padding: 0px 5px;
	cursor: pointer;
}

.price-location {
	display: flex;
	justify-content: space-between;
	margin-top: 12px;
}

.price-details {
	display: flex;
	align-items: center;
	gap: 10px;
	justify-content: center;
}

.price-details p {
	margin: 0;
	text-transform: uppercase;
	cursor: pointer;
}

/* box appearwhen click */
.contact-box {
	display: none;
	background: #fff;
	border: 1px solid #ccc;
	position: absolute;
	width: 60%;
	bottom: 15%;
	right: 12px;
	border-radius: 8px;
	padding: 12px;
	margin-top: 15px;
	box-shadow: 0px 4px 10px rgba(0, 0, 0, 0.1);
}

.contact-box p {
	margin: 8px 0;
	font-weight: 600;
	color: #777;
}

.contact-box-test {
	display: none;
	background: #fff;
	border: 1px solid #ccc;
	position: absolute;
	width: 60%;
	bottom: 15%;
	left: 12px;
	border-radius: 8px;
	padding: 12px;
	margin-top: 15px;
	box-shadow: 0px 4px 10px rgba(0, 0, 0, 0.1);
}

.contact-box-test p {
	margin: 8px 0;
	font-weight: 600;
	color: #777;
}
</style>
<script src="https://kit.fontawesome.com/ae73087723.js"
	crossorigin="anonymous"></script>
</head>

<body>

	<jsp:include page="applicationHeader.jsp"></jsp:include>
	<div id="bikeCardsContainer"
		style="display: flex; flex-wrap: wrap; gap: 20px; justify-content: center;"></div>

	<div class="card">
		<div class="image-wrapper">
			<i class="fa-solid fa-heart heart-icon"></i>
		</div>
		<div>
			<img src="assets/banner1.jpg" alt="Bike" id="bikeImage" />
		</div>

		<div
			style="height: 1px; width: 100%; background-color: #a9a9a9; margin-top: 20px;"></div>

		<div class="card-content">
			<div>
				<p class="card-title">2013 Bajaj Pulsar 150</p>
				<p class="card-sub-title">6 Month Warranty | 1 Service Free for
					8 months</p>
			</div>

			<div class="card-details">
				<p id="kmsDriven">45000 km</p>
				<p id="fuelType">Petrol</p>
				<p id="ownership">1st owner</p>
			</div>

			<div class="price-location">
				<div class="price-details">
					<p style="color: #ff8c00; font-weight: 700; font-size: 18px;"
						id="price">&#8377; 35000</p>
					<p style="font-weight: 700; text-decoration: underline;">Check
						EMI</p>
				</div>
				<div class="price-details">
					<img src="assets/maps.png" alt="Location"
						style="width: 16px; height: 16px; margin: 0;" />
					<p style="color: #777; font-size: 14px;" id="location">Nagpur</p>
				</div>
			</div>

			<div class="card-actions"
				style="margin-top: 20px; display: flex; justify-content: space-between; align-items: center;">
				<button class="book-btn"
					style="padding: 10px 15px; background-color: rgb(0, 0, 125); color: white; border: none; border-radius: 5px; cursor: pointer; font-weight: 600;">Book
					Test Drive</button>
				<button class="contact-btn"
					style="padding: 10px 15px; background-color: rgb(0, 0, 125); color: white; border: none; border-radius: 5px; cursor: pointer; font-weight: 600;">Contact
					Us</button>
			</div>

			<!-- box 1 model -->

			<div class="contact-box" id="contactBox">
				<p>Contact Us</p>
				<div style="display: flex; align-items: center; gap: 10px;">
					<img src="assets/telephone2.png" alt=""
						style="width: 16px; height: 16px; margin: 0;">
					<p style="font-size: 14px; font-weight: 400;">9876543210</p>
				</div>
				<div style="display: flex; align-items: center; gap: 10px;">
					<img src="assets/telephone2.png" alt=""
						style="width: 16px; height: 16px; margin: 0;">
					<p style="font-size: 14px; font-weight: 400;">9876543210</p>
				</div>
				<div style="display: flex; align-items: center; gap: 10px;">
					<img src="assets/telephone2.png" alt=""
						style="width: 16px; height: 16px; margin: 0;">
					<p style="font-size: 14px; font-weight: 400;">9876543210</p>
				</div>

				<div id="closeBox" style="text-align: end; cursor: pointer;">
					<p style="color: blue;">Close</p>
				</div>
			</div>


			<!-- box 2 model -->

			<div class="contact-box-test" id="contactTest">
				<p>Test Drive</p>
				<input type="number" name="" id=""
					style="width: 100%; padding: 8px; margin: 8px 0; border: 1px solid #ccc; border-radius: 4px;"
					placeholder="Enter mobile no">

				<div
					style="display: flex; justify-content: end; margin-top: 12px; gap: 12px;">
					<p id="cancelTest"
						style="margin: 0; font-weight: 400; cursor: pointer; text-transform: uppercase; font-size: 14px">Cancel</p>
					<p
						style="margin: 0; font-weight: 400; cursor: pointer; text-transform: uppercase; font-size: 14px">Ok</p>
				</div>
			</div>

		</div>
	</div>

	<jsp:include page="applicationFooter.jsp"></jsp:include>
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
    </script>

	<div id="userContainer"></div>

	<script>
	document.addEventListener("DOMContentLoaded", function () {
	    const API_URL = "getAllUserData";  // ✅ your backend endpoint
	    const IMAGE_BASE_PATH = "uploads/"; // ✅ adjust as per your image folder

	    fetch(API_URL)
	        .then(response => response.json())
	        .then(data => {
	            const container = document.getElementById("bikeContainer");
	            container.innerHTML = ""; // clear loading spinner

	            if (!data || data.length === 0) {
	                container.innerHTML = "<p>No bikes found.</p>";
	                return;
	            }

	            data.forEach(item => {
	                const bike = item.addbike;
	                const card = `
	                  <div class="col-lg-3 col-md-6 col-12 mb-4">
	                    <div class="cards p-2">
	                      <div>
	                        <img src="${IMAGE_BASE_PATH}${bike.bike1imageName}" 
	                             alt="${bike.brand} ${bike.models}" 
	                             class="w-100 img-fluid"
	                             style="border-radius: 7px; height:200px; object-fit:cover;" 
	                             loading="lazy">
	                      </div>

	                      <div class="card-content mt-2">
	                        <div>
	                          <p class="card-title">${bike.year} ${bike.brand} ${bike.models} ${bike.veriant || ""}</p>
	                          <p class="card-sub-title">${bike.serviceWarrenty || "No warranty info"}</p>
	                        </div>

	                        <div class="card-details">
	                          <p>${bike.drivenKms} km</p>
	                          <p>${bike.fuel}</p>
	                          <p>${bike.noOfOwner}</p>
	                        </div>

	                        <div class="price-location d-flex justify-content-between align-items-center">
	                          <div class="price-details">
	                            <p style="color: #ff8c00; font-weight: 700; font-size: 18px;">
	                              ₹ ${bike.price}
	                            </p>
	                            <p style="font-weight: 700; text-decoration: underline;">Check EMI</p>
	                          </div>
	                          <div class="price-details d-flex align-items-center">
	                            <img src="assets/maps.png" alt="Location"
	                                style="width: 16px; height: 16px; margin-right:4px;" />
	                            <p style="color: #777; font-size: 14px;">${bike.location}</p>
	                          </div>
	                        </div>
	                      </div>
	                    </div>
	                  </div>
	                `;
	                container.insertAdjacentHTML("beforeend", card);
	            });
	        })
	        .catch(error => {
	            console.error("Error fetching bikes:", error);
	            document.getElementById("bikeContainer").innerHTML = "<p>Error loading bikes.</p>";
	        });
	});

</script>



	<script
		src="https://cdn.jsdelivr.net/npm/jquery@3.6.0/dist/jquery.min.js"></script>
</body>

</html>