<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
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
.nav-link.active {
	color: blue !important;
	font-weight: bold;
}

.form-control:focus{
	border-color: inherit;
	box-shadow: none;
	-webkit-box-shadow:none;
}
</style>
</head>
<body>

	<nav
		class="navbar navbar-expand-md navbar-dark navbar-custom fixed-top shadow-sm">
		<div class="container-fluid px-4">
			<a class="navbar-brand" href="applicationHome"> <img src="./assets/logo.png"
				alt="Logo" width="80">
			</a>


			<button class="navbar-toggler" type="button"
				data-bs-toggle="collapse" data-bs-target="#navbarNav"
				aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
				<span> <img src="./assets/menu.png" alt="menu_icon"
					class="img-fluid" width="30" height="30">
				</span>
				<!-- Bootstrap Icons used -->
			</button>

			<div class="collapse navbar-collapse justify-content-center"
				id="navbarNav">
				<ul class="navbar-nav mb-2 mb-md-0">
					<li class="nav-item"><a class="nav-link custom-nav-link"
						aria-current="page" href="applicationHome">HOME</a></li>
					<li class="nav-item"><a class="nav-link custom-nav-link"
						href="applicationBuyBike">BUY BIKE</a></li>
						<li class="nav-item"><a id="sellBikeLinkDesktop" class="nav-link custom-nav-link"
						>SELL BIKE</a></li>
					<!-- 	<li class="nav-item"><a class="nav-link custom-nav-link"
						href="addBikeApplication">SELL BIKE</a></li> -->
					<li class="nav-item"><a class="nav-link custom-nav-link"
						href="applicationLoan">LOAN</a></li>
				</ul>
			</div>

			<div class="d-none d-md-flex">
				<!-- <form class="d-flex w-50" role="search"
					onsubmit="event.preventDefault(); performSearch();">
					<input class="form-control me-2" type="search"
						placeholder="Search bikes, brands, models..." aria-label="Search"
						id="bikeSearchInput">
					
				</form> -->
				<div class="nav-item dropdown d-flex align-items-center gap-2">
					<div class="px-2">
						<form role="search" onsubmit="event.preventDefault(); performSearch();">
							<input class="m-1 form-control " type="search"
								style="font-size: 16px; outline: none; border: 1px solid primary; background-color: none"
								type="text" name="" id="bikeSearchInput"
								placeholder="Search bikes, brands, models..." aria-label="Search">
						</form>
					</div>
					
					<div>
						<button id="callBtn" class="btn bg-black text-white">Call Us</button>
					</div>
					          
				</div>
			</div>


		</div>
	</nav>
	
	<nav class="mobile-bottom-nav d-md-none">
    <a href="applicationHome" class="nav-item active">
        <i class="fas fa-home"></i>
        <span>Home</span>
    </a>
    <a href="applicationBuyBike" class="nav-item">
        <i class="fas fa-motorcycle"></i>
        <span>Buy</span>
    </a>
    <a id="sellBikeLinkMobile" class="nav-item">
        <i class="fas fa-handshake"></i>
        <span>Sell</span>
    </a>
    <a href="applicationLoan" class="nav-item">
        <i class="fas fa-coins"></i>
        <span>Loan</span>
    </a>
    <a href="#contact" class="nav-item">
        <i class="fas fa-phone-alt"></i>
        <span>Contact</span>
    </a>
</nav>

	<script src="js/script.js"></script>
	<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.bundle.min.js"
        integrity="sha384-kenU1KFdBIe4zVF0s0G1M5b4hcpxyD9F7jL+jjXkk+Q2h455rYXK/7HAuoJl+0I4" crossorigin="anonymous">
	</script>
	<script>
document.addEventListener("DOMContentLoaded", function () {
    let savedCity = sessionStorage.getItem("city");

    if (savedCity && savedCity.trim() !== "") {
        document.getElementById("citySpan").innerText = savedCity;
    } else {
        document.getElementById("citySpan").innerText = "Select City";
    }
});
</script>

	<script>
  document.addEventListener("DOMContentLoaded", function () {
    const currentPath = window.location.pathname; // current page URL path
    const links = document.querySelectorAll(".nav-link");

    links.forEach(link => {
      if (currentPath.includes(link.getAttribute("href"))) {
        link.classList.add("active"); // highlight current
      } else {
        link.classList.remove("active");
      }
    });
  });
</script>


<!-- <script>
  function openStorePopup() {
    // Avoid multiple popups
    if (document.getElementById("storePopup")) return;

    const popupHtml = `
      <div id="storePopup" style="
        position:fixed; top:0; left:0; width:100%; height:100%;
        background:rgba(0,0,0,0.6); display:flex; justify-content:center; align-items:center; z-index:9999;">
        <div style="background:#fff; padding:20px; border-radius:10px; text-align:center; width:300px;">
          <h5 style="margin-bottom:15px;">Get App</h5>
          <button onclick="goToPlayStore()" style="margin:5px; padding:10px 20px; background:rgb(0,0,125); color:white; border:none; border-radius:5px; cursor:pointer;">Play Store</button>
          <button onclick="comingSoon()" style="margin:5px; padding:10px 20px; background:gray; color:white; border:none; border-radius:5px; cursor:pointer;">iOS Store</button>
          <div style="margin-top:15px;">
            <button onclick="closeStorePopup()" style="background:none; border:none; color:red; cursor:pointer;">Close</button>
          </div>
        </div>
      </div>
    `;
    document.body.insertAdjacentHTML("beforeend", popupHtml);

    // Optional: close popup when clicking outside
    document.getElementById("storePopup").addEventListener("click", function(e){
      if(e.target.id === "storePopup") closeStorePopup();
    });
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

  // Attach popup to the Call Us button
  document.getElementById("callBtn").addEventListener("click", openStorePopup);
</script> -->

<!-- SELL BIKE Nav Item -->


<!-- JS Script -->
<script>
  // ✅ Open the popup
  function openStorePopup() {
    // Check if popup already exists
    let popup = document.getElementById("storePopup");

    if (!popup) {
      // If not exists, create it
      const popupHtml = `
        <div id="storePopup" style="
            position:fixed; top:0; left:0; width:100%; height:100%;
            background:rgba(0,0,0,0.6); display:flex; justify-content:center; align-items:center; z-index:9999;">
            <div style="background:#fff; padding:20px; border-radius:10px; text-align:center; width:300px;">
                <h5 style="margin-bottom:15px;">Choose Store</h5>
                <button onclick="goToPlayStore()" style="margin:5px; padding:10px 20px; background:rgb(0,0,125); color:white; border:none; border-radius:5px; cursor:pointer;">
                    <img src="./assets/playstore.png" alt="Play Store" style="width:25px; height:29px;"/>
                </button>
                <button onclick="comingSoon()" style="margin:5px; padding:10px 20px; background:gray; color:white; border:none; border-radius:5px; cursor:pointer;">
                    <img src="./assets/apple.png" alt="Apple Store" style="width:25px; height:29px;"/>
                </button>
                <div style="margin-top:15px;">
                    <button onclick="closeStorePopup()" style="background:none; border:none; color:red; cursor:pointer;">Close</button>
                </div>
            </div>
        </div>
      `;
      document.body.insertAdjacentHTML("beforeend", popupHtml);
    } else {
      // If exists but hidden, show it again
      popup.style.display = "flex";
    }
  }

  // ✅ Close the popup
  function closeStorePopup() {
    const popup = document.getElementById("storePopup");
    if (popup) popup.style.display = "none";
  }

  // ✅ Play Store redirect
  function goToPlayStore() {
    window.open(
      "https://play.google.com/store/apps/details?id=com.userapp.RightChoice",
      "_blank"
    );
    closeStorePopup();
  }

  // ✅ iOS Coming Soon
  function comingSoon() {
    alert("Coming soon on iOS Store 🚀");
    closeStorePopup();
  }

  // ✅ Attach click event to SELL BIKE link
 document.addEventListener("DOMContentLoaded", function () {
  const sellDesktop = document.getElementById("sellBikeLinkDesktop");
  const sellMobile = document.getElementById("sellBikeLinkMobile");

  [sellDesktop, sellMobile].forEach(link => {
    if (link) {
      link.addEventListener("click", function (e) {
        e.preventDefault();
        openStorePopup();
      });
    }
  });
});

  
  const navItems = document.querySelectorAll('.mobile-bottom-nav .nav-item');
  navItems.forEach(item => {
      item.addEventListener('click', () => {
          navItems.forEach(i => i.classList.remove('active'));
          item.classList.add('active');
      });
  });
</script>


</body>


</body>
</html>
