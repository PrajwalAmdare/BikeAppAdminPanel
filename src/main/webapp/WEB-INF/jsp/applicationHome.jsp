<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8" />
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<meta name="viewport" content="width=device-width, initial-scale=1.0" />
<link rel="stylesheet" href="style.css">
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
	width: 100%;
	min-height: 450px;
	background-color: #f9f9f9;
	border-radius: 10px;
	box-shadow: 0 1px 3px rgba(0, 0, 0.4, 0.4);
	overflow: hidden;
	/* margin: 20px; */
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

/* video css  */
.homepage {
	width: 100%;
	max-width: 1850px;
	margin-right: 20px;
	margin-left: 30px;
	margin-bottom: 40px;
}

.videocard {
	display: flex;
	flex-direction: row;
	background: #fff;
	border-radius: 12px;
	overflow: hidden;
	box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
}

.videocard-video {
	flex: 1;
	min-width: 50%; 
	max-height : 600px;
	overflow: hidden;
	max-height: 600px; /* show controls */
}

.videocard-video video {
	width: 100%;
	height: 100%;
	object-fit: cover;
}

.videocard-content {
	flex: 1;
	padding: 40px;
	display: flex;
	flex-direction: column;
	justify-content: center;
	text-align: left;
}

.videocard-content h2 {
	font-size: 24px;
	margin-bottom: 15px;
	color: #333;
}

.videocard-content p {
	font-size: 16px;
	line-height: 1.6;
	color: #555;
}

/* faq style */
.faq-container {
	width: 100%;
	max-width: 1850px;
	margin-left: 30px;
	margin-bottom: 20px;
}

.faq-container h2 {
	text-align: left;
	margin-bottom: 30px;
	font-size: 28px;
}

.faq-grid {
	display: grid;
	grid-template-columns: 1fr 1fr;
	gap: 30px;
}

.faq-item {
	border-bottom: 1px solid #ddd;
	padding: 10px 0;
}

.faq-question {
	width: 100%;
	background: none;
	border: none;
	font-size: 16px;
	text-align: left;
	padding: 10px 0;
	cursor: pointer;
	font-weight: 500;
	display: flex;
	justify-content: space-between;
	align-items: center;
}

.faq-answer {
	max-height: 0px;
	overflow: hidden;
	transition: max-height 0.4s ease, padding 0.3s ease;
}

.faq-answer p {
	padding: 0;
	margin: 0;
	font-size: 14px;
	color: #555;
}
</style>
<script src="https://kit.fontawesome.com/ae73087723.js"
	crossorigin="anonymous"></script>
</head>

<body>

	<jsp:include page="applicationHeader.jsp"></jsp:include>
	<!-- <div id="bikeCardsContainer"></div> -->
	<!-- Banner Section -->
	<div id="heroCarousel" class="carousel slide" data-bs-ride="carousel">

		<!-- Indicators -->
		<div class="carousel-indicators" id="carouselIndicators"></div>

		<!-- Slides -->
		<div class="carousel-inner" id="carouselItems" style="width: 100%;"></div>

		<!-- Controls -->
		<button class="carousel-control-prev" type="button"
			data-bs-target="#heroCarousel" data-bs-slide="prev">
			<span class="carousel-control-prev-icon" aria-hidden="true"></span> <span
				class="visually-hidden">Previous</span>
		</button>
		<button class="carousel-control-next" type="button"
			data-bs-target="#heroCarousel" data-bs-slide="next">
			<span class="carousel-control-next-icon" aria-hidden="true"></span> <span
				class="visually-hidden">Next</span>
		</button>
	</div>



	<div
		class="px-4 pt-3 d-flex align-items-center justify-content-between">
		<p style="font-size: 28px; margin: 0">All Bikes</p>
		<a href="applicationBuyBike" class="text-primary"
			style="cursor: pointer">View More</a>
	</div>

	<div>
		<div class="row mx-3">
			<div class="col-12 mb-4">
				<div id="loader"
					class="d-flex justify-content-center align-items-center"
					style="height: 300px;">
					<div class="spinner-border text-primary" role="status"
						style="width: 3rem; height: 3rem;">
						<span class="visually-hidden">Loading...</span>
					</div>
				</div>
			</div>






		</div>
	</div>


	<!-- Video section -->

	<div class="homepage">
		<div class="videocard">

			<!-- Left: Video -->
			<div class="videocard-video">
				<video controls playsinline webkit-playsinline>
					<source src="./assets/video.mp4" type="video/mp4">
				</video>
			</div>

			<!-- Right: Content -->
			<div class="videocard-content">
				<h2>Welcome to Our Platform of OS</h2>
				<p>Experience innovation like never before. Our platform brings
					you the best tools and solutions to make your journey smoother and
					smarter. Stay connected and explore endless possibilities.</p>

				<h2>Welcome to Our Platform</h2>
				<p>Experience innovation like never before. Our platform brings
					you the best tools and solutions to make your journey smoother and
					smarter. Stay connected and explore endless possibilities.</p>

				<h2>Welcome to Our Platform</h2>
				<p>Experience innovation like never before. Our platform brings
					you the best tools and solutions to make your journey smoother and
					smarter. Stay connected and explore endless possibilities.</p>
			</div>

		</div>
	</div>


	<!-- faq section -->

	<div class="faq-container">
		<h2>Frequently Asked Questions</h2>

		<div class="faq-grid">
			<!-- Left Side FAQs -->
			<div class="faq-column">
				<div class="faq-item">
					<button class="faq-question">
						How do I list my bike for sale? <span>+</span>
					</button>
					<div class="faq-answer">
						<p>You can easily create an account, upload bike details, add
							images, and set your asking price in just a few steps.</p>
					</div>
				</div>
				<div class="faq-item">
					<button class="faq-question">
						Is there any listing fee?<span>+</span>
					</button>
					<div class="faq-answer">
						<p>No, creating a basic listing is free. We also offer premium
							plans for more visibility.</p>
					</div>
				</div>
				<div class="faq-item">
					<button class="faq-question">
						How do I contact a seller? <span>+</span>
					</button>
					<div class="faq-answer">
						<p>Each bike listing has a “Contact Seller” option where
							you can chat directly or request a call.</p>
					</div>
				</div>
				<div class="faq-item">
					<button class="faq-question">
						Can I negotiate the price? <span>+</span>
					</button>
					<div class="faq-answer">
						<p>Yes, buyers can send offers, and sellers have the option to
							accept, reject, or counter them.</p>
					</div>
				</div>
				<div class="faq-item">
					<button class="faq-question">
						Do you verify the bikes listed? <span>+</span>
					</button>
					<div class="faq-answer">
						<p>We encourage sellers to upload documents, and verified
							bikes get a “Verified” badge for buyer trust.</p>
					</div>
				</div>
			</div>

			<!-- Right Side FAQs -->
			<div class="faq-column">
				<div class="faq-item">
					<button class="faq-question">
						What payment options are available? <span>+</span>
					</button>
					<div class="faq-answer">
						<p>Buyers and sellers can finalize payments directly. For
							safety, we also support secure online payment options.</p>
					</div>
				</div>
				<div class="faq-item">
					<button class="faq-question">
						Can I buy bikes from outside my city?<span>+</span>
					</button>
					<div class="faq-answer">
						<p>Yes! Many sellers offer intercity delivery. You can filter
							results by location or delivery availability.</p>
					</div>
				</div>
				<div class="faq-item">
					<button class="faq-question">
						How do I ensure I am buying a genuine bike? <span>+</span>
					</button>
					<div class="faq-answer">
						<p>Check the bike’s RC, insurance papers, and verify the
							chassis number. Use our “Bike Check Service” for extra
							safety.</p>
					</div>
				</div>
				<div class="faq-item">
					<button class="faq-question">
						Is there a refund policy if I don’t like the bike after
						purchase? <span>+</span>
					</button>
					<div class="faq-answer">
						<p>Since bikes are listed by individual sellers, refunds
							depend on the seller’s terms. Always check before purchasing.</p>
					</div>
				</div>
				<div class="faq-item">
					<button class="faq-question">
						Can I exchange my old bike for another?<span>+</span>
					</button>
					<div class="faq-answer">
						<p>Yes, we allow bike exchange listings where you can swap
							your bike with another seller’s.</p>
					</div>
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

	<script>
    const faqs = document.querySelectorAll(".faq-question");

    faqs.forEach(btn => {
      btn.addEventListener("click", () => {
        const answer = btn.nextElementSibling;

        if (answer.style.maxHeight && answer.style.maxHeight !== "0px") {
          // close
          answer.style.maxHeight = "0px";
          answer.style.padding = "0";
          btn.querySelector("span").textContent = "+";
        } else {
          // open → expand height based on content
          answer.style.maxHeight = answer.scrollHeight + 50 + "px"; // added +50 for more space
          answer.style.padding = "10px 0";
          btn.querySelector("span").textContent = "-";
        }
      });
    });
    </script>



	<script src="js/script.js"></script>
	<script src="js/applicationHome.js"></script>


	<script
		src="https://cdn.jsdelivr.net/npm/jquery@3.6.0/dist/jquery.min.js"></script>
</body>

</html>