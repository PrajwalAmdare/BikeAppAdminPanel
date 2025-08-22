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
	
<link rel="stylesheet" href="css/style.css">
<link
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css"
	rel="stylesheet">
<title>Right Choice Bike Bazar</title>
<style>
</style>
</head>

<body>



	<jsp:include page="applicationHeader.jsp"></jsp:include>
 

	<!-- Banner Section -->
	<div id="heroCarousel" class="carousel slide" data-bs-ride="carousel">

		<!-- Indicators -->
		<div class="carousel-indicators" id="carouselIndicators"></div>

		<!-- Slides -->
		<div class="carousel-inner" id="carouselItems"></div>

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



		<!-- Bike Containers -->

 <div class="col-lg-8 col-sm-12 col-12">
  <div class="pt-sm-5 pt-lg-0 pt-5">
    <div class="d-flex align-items-center mb-4">
      <h4 class="fw-bold mb-0" style="margin-left: 10px;">Recently Viewed</h4>
      <hr class="flex-grow-1 mx-3" style="height:2px; background:#f1c40f; opacity:1; border:none;">
    </div>
    <div class="row g-4" id="bikeContainer">
      <!-- Cards will be rendered here -->
      <div class="text-center my-5 w-100">
        <div class="spinner-border text-primary" role="status">
          <span class="visually-hidden">Loading...</span>
        </div>
        <p class="mt-2">Loading bikes...</p>
      </div>
    </div>
  </div>
</div>

	<jsp:include page="applicationFooter.jsp"></jsp:include>



	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.bundle.min.js"
		integrity="sha384-kenU1KFdBIe4zVF0s0G1M5b4hcpxyD9F7jL+jjXkk+Q2h455rYXK/7HAuoJl+0I4"
		crossorigin="anonymous">
		
	</script>
	<script src="js/script.js"></script>
	 <script src ="js/applicationHome.js"></script>
	
</body>

</html>