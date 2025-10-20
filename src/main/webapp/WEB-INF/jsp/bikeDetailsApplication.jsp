<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css"
	rel="stylesheet"
	integrity="sha384-rbsA2VBKQhggwzxH7pPCaAqO46MgnOM80zW1RWuH61DGLwZJEdK2Kadq2F9CUG65"
	crossorigin="anonymous">
<link rel="stylesheet" href="./style.css">
<link
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css"
	rel="stylesheet">

<!-- flat flatpickr -->
<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/flatpickr/dist/flatpickr.min.css">
<script src="https://cdn.jsdelivr.net/npm/flatpickr"></script>

<title>Right Choice Bike Bazar</title>
<link rel="stylesheet" href="style.css">
</head>

<body>
	<jsp:include page="applicationHeader.jsp"></jsp:include>

	<div id="bikeDetailsContainer"></div>
	<div class="container-fluid pt-4">
		<div class="row">
			<!-- Product Images -->
			<div class="col-md-6 mb-4">
				<div class="">
					<img
						src="https://images.unsplash.com/photo-1444881421460-d838c3b98f95?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w0NzEyNjZ8MHwxfHNlYXJjaHw1fHx3YXRjaHxlbnwwfDB8fHwxNzM0OTY1MTc4fDA&ixlib=rb-4.0.3&q=80&w=1080"
						class="card-img-top" alt="Product Image" id="image1">
					<div class="card-body mt-4">
						<div class="row">
							<div class="col-3 p-0"
								style="display: flex; justify-content: center; align-items: center">
								<img
									src="https://images.unsplash.com/photo-1434056886845-dac89ffe9b56?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w0NzEyNjZ8MHwxfHNlYXJjaHwyfHx3YXRjaHxlbnwwfDB8fHwxNzM0OTY1MTc4fDA&ixlib=rb-4.0.3&q=80&w=1080"
									class="img-thumbnail" alt="Thumbnail 1" id="image2"
									style="height: 200px; width: 200px">
							</div>
							<div class="col-3 p-0"
								style="display: flex; justify-content: center; align-items: center">
								<img
									src="https://images.unsplash.com/photo-1495857000853-fe46c8aefc30?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w0NzEyNjZ8MHwxfHNlYXJjaHw2fHx3YXRjaHxlbnwwfDB8fHwxNzM0OTY1MTc4fDA&ixlib=rb-4.0.3&q=80&w=1080"
									class="img-thumbnail" alt="Thumbnail 2" id="image3"
									style="height: 200px; width: 200px">
							</div>
							<div class="col-3 p-0"
								style="display: flex; justify-content: center; align-items: center">
								<img
									src="https://images.unsplash.com/photo-1451859757691-f318d641ab4d?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w0NzEyNjZ8MHwxfHNlYXJjaHw3fHx3YXRjaHxlbnwwfDB8fHwxNzM0OTY1MTc4fDA&ixlib=rb-4.0.3&q=80&w=1080"
									class="img-thumbnail" alt="Thumbnail 3" id="image4"
									style="height: 200px; width: 200px">
							</div>
							<div class="col-3 p-0"
								style="display: flex; justify-content: center; align-items: center">
								<img
									src="https://images.unsplash.com/photo-1490915785914-0af2806c22b6?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w0NzEyNjZ8MHwxfHNlYXJjaHwzfHx3YXRjaHxlbnwwfDB8fHwxNzM0OTY1MTc4fDA&ixlib=rb-4.0.3&q=80&w=1080"
									class="img-thumbnail" alt="Thumbnail 4" id="image5"
									style="height: 200px; width: 200px">
							</div>
						</div>
					</div>
				</div>
			</div>

			<!-- Product Details -->
			<div class="col-md-6">

				<div class="card card-custom-detailspage shadow-sm p-3"
					style="max-width: 800px; width: 100%;">
					<div>
						<div class="d-flex justify-content-between align-items-center">
							<h3 class="h2"  id="bikeTitle">Bajaj Pulsar</h3>
							<h3 class="h4" id="bikePrice">₹ 35000</h3>
						</div>
						<h5 class="my-3">Bike overview</h5>
					</div>

					<div class="container">
						<div class="row mb-3">
							<div class="col-md-4 col-12 d-flex align-items-center gap-4">
								<div class="info-title-detailspage">
									<img src="./assets/bikeregno.jpg" alt="reg-no"
										style="width: 24px; height: 24px;">
								</div>
								<div class="info-value-detailspage">
									<p class="m-0"
										style="font-size: 13px; font-weight: 400; color: #6c757d;">Reg
										year</p>
									<p class="m-0" style="font-size: 18px;"  id="regYear">2013</p>
								</div>
							</div>
							<div class="col-md-4 col-12 d-flex align-items-center gap-4">
								<div class="info-title-detailspage">
									<img src="./assets/bikebrand.jpg" alt="brand"
										style="width: 24px; height: 24px;">
								</div>
								<div class="info-value-detailspage">
									<p class="m-0"
										style="font-size: 13px; font-weight: 400; color: #6c757d;">Brand</p>
									<p class="m-0" style="font-size: 18px;" id="brand">Bajaj</p>
								</div>
							</div>
							<div class="col-md-4 col-12 d-flex align-items-center gap-4">
								<div class="info-title-detailspage">
									<img src="./assets/bikemodel.jpg" alt="model"
										style="width: 24px; height: 24px;">
								</div>
								<div class="info-value-detailspage">
									<p class="m-0"
										style="font-size: 13px; font-weight: 400; color: #6c757d;">Model</p>
									<p class="m-0" style="font-size: 18px;"  id="model">Pulsar</p>
								</div>
							</div>
						</div>
						<div class="divider-detailspage"></div>

						<div class="row mb-3">
							<div class="col-md-4 col-12 d-flex align-items-center gap-4">
								<div class="info-title-detailspage">
									<img src="./assets/bikekm.jpg" alt="odometer"
										style="width: 24px; height: 24px;">
								</div>
								<div class="info-value-detailspage">
									<p class="m-0"
										style="font-size: 13px; font-weight: 400; color: #6c757d;">Km
										driven</p>
									<p class="m-0" style="font-size: 18px;" id="kmsDriven">45000 Km</p>
								</div>
							</div>
							<div class="col-md-4 col-12 d-flex align-items-center gap-4">
								<div class="info-title-detailspage">
									<img src="./assets/bikefuel.jpg" alt="fuel"
										style="width: 24px; height: 24px;">
								</div>
								<div class="info-value-detailspage">
									<p class="m-0"
										style="font-size: 13px; font-weight: 400; color: #6c757d;">Fuel
										type</p>
									<p class="m-0" style="font-size: 18px;" id="fuelType">Petrol</p>
								</div>
							</div>
							<div class="col-md-4 col-12 d-flex align-items-center gap-4">
								<div class="info-title-detailspage">
									<img src="./assets/bikeownership.jpg" alt="ownership"
										style="width: 24px; height: 24px;">
								</div>
								<div class="info-value-detailspage">
									<p class="m-0"
										style="font-size: 13px; font-weight: 400; color: #6c757d;">Ownership</p>
									<p class="m-0" style="font-size: 18px;"  id="ownership">Single</p>
								</div>
							</div>
						</div>
						<div class="divider-detailspage"></div>

						<div class="row mb-3">
							<div class="col-md-4 col-12 d-flex align-items-center gap-4">
								<div class="info-title-detailspage">
									<img src="./assets/bikeinsurance.jpg" alt="insurance"
										style="width: 24px; height: 24px;">
								</div>
								<div class="info-value-detailspage">
									<p class="m-0"
										style="font-size: 13px; font-weight: 400; color: #6c757d;">Insurance</p>
									<p class="m-0" style="font-size: 18px;" id="insurance">No</p>
								</div>
							</div>
						</div>
					</div>

					<div class="d-flex mt-2 gap-4">
						<button class="btn btn-primary" onclick="openStorePopup()">Book test drive</button>
						<button class="btn btn-primary" onclick="openStorePopup()">Contact Us</button>
					</div>
				</div>
			</div>
		</div>
	</div>

	<jsp:include page="applicationFooter.jsp"></jsp:include>
	<script src="js/bikedetails.js"></script>


	<script>
        // Wait for the DOM to load
        document.addEventListener("DOMContentLoaded", function () {
            // Select all thumbnail images
            const thumbnails = document.querySelectorAll(".img-thumbnail");
            // Select the main image
            const mainImage = document.querySelector(".card-img-top");

            // Loop through each thumbnail and add a click event
            thumbnails.forEach(thumbnail => {
                thumbnail.addEventListener("click", function () {
                    // Update the main image's src and alt attributes
                    mainImage.src = this.src;
                    mainImage.alt = this.alt;
                });
            });
        });
    </script>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.bundle.min.js"
		integrity="sha384-kenU1KFdBIe4zVF0s0G1M5b4hcpxyD9F7jL+jjXkk+Q2h455rYXK/7HAuoJl+0I4"
		crossorigin="anonymous">
	</script>

<!-- 	<script src="js/applicationHome.js"></script>
 -->

</body>

</html>