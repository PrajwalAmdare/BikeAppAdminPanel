<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
  <head>
    <meta charset="ISO-8859-1" />
    <title>Bike Details</title>
    <script
      src="https://kit.fontawesome.com/ae73087723.js"
      crossorigin="anonymous"
    ></script>
    <link
      href="https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css"
      rel="stylesheet"
    />
    <script src="https://cdnjs.cloudflare.com/ajax/libs/apexcharts/3.46.0/apexcharts.min.js"></script>
    <link
      rel="stylesheet"
      href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css"
    />
    <script
      src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.11.8/dist/umd/popper.min.js"
      integrity="sha384-I7E8VVD/ismYTF4hNIPjVp/Zjvgyol6VFvRkX/vR+Vc4jQkC+hVqc2pM8ODewa9r"
      crossorigin="anonymous"
    ></script>
    <script
      src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.min.js"
      integrity="sha384-0pUGZvbkm6XF6gxjEnlmuGrJXVbNuzT9qBBavbLwCsOGabYfZo0T0to5eqruptLy"
      crossorigin="anonymous"
    ></script>
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.5.1/jquery.min.js"></script>
  </head>
  <body>
    <jsp:include page="sidenav.jsp"></jsp:include>
    <jsp:include page="header.jsp"></jsp:include>
    <main id="main" class="main">
      <div class="pagetitle">
        <h1>Bike Details</h1>
        <nav>
          <ol class="breadcrumb">
            <li class="breadcrumb-item">
              <a href="/">
                <i class="fa-solid fa-motorcycle"></i>
              </a>
            </li>
            <li class="breadcrumb-item action">Bike Details</li>
          </ol>
        </nav>
      </div>
      <div class="row d-flex justify-content-between">
        <div class="col-lg-6 mb-4">
          <div class="mx-2">
            <div
              class="row bg-white shadow-lg py-3"
              style="border-radius: 7px; font-family: 'Poppins', sans-serif"
            >
              <div class="col-12">
                <div style="width: 100%; height: 350px">
                  <img
                    src="uploads/shine1.jpg"
                    alt="imagebig"
                    id="bike1imagePreview"
                    width="100%"
                    height="100%"
                    class="largeimg"
                  />
                </div>
              </div>

              <div class="col-md-3 col-6 mt-3">
                <div
                  style="
                    width: 100%;
                    height: 80px;
                    border: 1px solid rgb(224, 224, 224);
                    border-radius: 10px;
                    cursor: pointer;
                  "
                >
                  <img
                    src="uploads/shine1.jpg"
                    alt="imagesmall1"
                    id="bike2imagePreview"
                    width="100%"
                    height="100%"
                    style="border-radius: 10px"
                    class="smallimg"
                  />
                </div>
              </div>

              <div class="col-md-3 col-6 mt-3">
                <div
                  style="
                    width: 100%;
                    height: 80px;
                    border: 1px solid rgb(224, 224, 224);
                    border-radius: 10px;
                    cursor: pointer;
                  "
                >
                  <img
                    src="uploads/shine3.jpg"
                    alt="imagesmall2"
                    id="bike2imagePreview"
                    width="100%"
                    height="100%"
                    style="border-radius: 10px"
                    class="smallimg"
                  />
                </div>
              </div>

              <div class="col-md-3 col-6 mt-3">
                <div
                  style="
                    width: 100%;
                    height: 80px;
                    border: 1px solid rgb(224, 224, 224);
                    border-radius: 10px;
                    cursor: pointer;
                  "
                >
                  <img
                    src="uploads/shine4.webp"
                    alt="imagesmall3"
                    id="bike3imagePreview"
                    width="100%"
                    height="100%"
                    style="border-radius: 10px"
                    class="smallimg"
                  />
                </div>
              </div>

              <div class="col-md-3 col-6 mt-3">
                <div
                  style="
                    width: 100%;
                    height: 80px;
                    border: 1px solid rgb(224, 224, 224);
                    border-radius: 10px;
                    cursor: pointer;
                  "
                >
                  <img
                    src="uploads/shine red 2.png"
                    alt="imagesmall4"
                    id="bike4imagePreview"
                    width="100%"
                    height="100%"
                    style="border-radius: 10px"
                    class="smallimg"
                  />
                </div>
              </div>
            </div>
          </div>
        </div>

        <div class="col-lg-6 mb-4">
          <div class="mb-4">
            <div
              class="row bg-white shadow-lg py-2"
              style="border-radius: 7px; font-family: 'Poppins', sans-serif"
            >
              <div class="col-md-12 py-2">
                <label
                  for="bike_name"
                  id="brand"
                  name="brand"
                  class="form-label m-0"
                  style="font-size: 22px; font-weight: 600"
                  >Royal Enfield</label
                >
                <label
                  for="bike_name"
                  id="models"
                  name="models"
                  class="form-label m-0"
                  style="font-size: 22px; font-weight: 600"
                  >Classic</label
                >
                <label
                  for="bike_name"
                  class="form-label m-0"
                  id="veriant"
                  name="veriant"
                  style="font-size: 22px; font-weight: 600"
                  >350</label
                >
              </div>

              <div class="col-md-4 col-4 py-2">
                <label
                  id="price"
                  name="price"
                  for="bike_name"
                  class="form-label m-0"
                  style="font-size: 15px"
                  >Price</label
                >
              </div>
              <div class="col-md-4 col-4 py-2 text-center">
                <span class="text-muted">:</span>
              </div>
              <div class="col-md-4 col-4 py-2 text-right">
                <label
                  for="bike_name"
                  class="form-label m-0 text-muted"
                  style="font-size: 14px"
                  >41000</label
                >
              </div>

              <div class="col-md-4 col-4 py-2">
                <label
                  for="bike_name"
                  class="form-label m-0"
                  style="font-size: 15px"
                  >Color</label
                >
              </div>
              <div class="col-md-4 col-4 py-2 text-center">
                <span class="text-muted">:</span>
              </div>
              <div class="col-md-4 col-4 py-2 text-right">
                <label
                  for="bike_name"
                  id="colour"
                  name="colour"
                  class="form-label m-0 text-muted"
                  style="font-size: 14px"
                  >Blue</label
                >
              </div>

              <div class="col-md-4 col-4 py-2">
                <label
                  for="bike_name"
                  class="form-label m-0"
                  style="font-size: 15px"
                  >Millage</label
                >
              </div>
              <div class="col-md-4 col-4 py-2 text-center">
                <span class="text-muted">:</span>
              </div>
              <div class="col-md-4 col-4 py-2 text-right">
                <label
                  for="bike_name"
                  class="form-label m-0 text-muted"
                  style="font-size: 14px"
                  >55</label
                >
              </div>

              <div class="col-md-4 col-4 py-2">
                <label
                  for="bike_name"
                  class="form-label m-0"
                  style="font-size: 15px"
                  >Purchase Year</label
                >
              </div>
              <div class="col-md-4 col-4 py-2 text-center">
                <span class="text-muted">:</span>
              </div>
              <div class="col-md-4 col-4 py-2 text-right">
                <label
                  id="year"
                  name="year"
                  for="bike_name"
                  class="form-label m-0 text-muted"
                  style="font-size: 14px"
                  >2012</label
                >
              </div>
            </div>
          </div>
          <div>
            <div
              class="row bg-white shadow-lg py-2"
              style="border-radius: 7px; font-family: 'Poppins', sans-serif"
            >
              <div class="col-md-12 py-2">
                <label
                  for="bike_name"
                  class="form-label m-0"
                  style="font-size: 22px; font-weight: 600"
                  >Seller Details</label
                >
              </div>
              <div class="col-md-4 col-4 py-2">
                <label
                  for="bike_name"
                  class="form-label m-0"
                  style="font-size: 15px"
                  >Name</label
                >
              </div>
              <div class="col-md-4 col-4 py-2 text-center">
                <span class="text-muted">:</span>
              </div>
              <div class="col-md-4 col-4 py-2 text-right">
                <label
                  for="bike_name"
                  id="sellername"
                  name="sellername"
                  class="form-label m-0 text-muted"
                  style="font-size: 14px"
                  >Niraj Ukey</label
                >
              </div>

              <div class="col-md-4 col-4 py-2">
                <label
                  for="bike_name"
                  class="form-label m-0"
                  style="font-size: 15px"
                  >Mobile No</label
                >
              </div>
              <div class="col-md-4 col-4 py-2 text-center">
                <span class="text-muted">:</span>
              </div>
              <div class="col-md-4 col-4 py-2 text-right">
                <label
                  for="bike_name"
                  id="phoneNo"
                  name="phoneNo"
                  class="form-label m-0 text-muted"
                  style="font-size: 14px"
                  >9999999999</label
                >
              </div>

              <div class="col-md-4 col-4 py-2">
                <label
                  for="bike_name"
                  class="form-label m-0"
                  style="font-size: 15px"
                  >Email Id</label
                >
              </div>
              <div class="col-md-4 col-4 py-2 text-center">
                <span class="text-muted">:</span>
              </div>
              <div class="col-md-4 col-4 py-2 text-right">
                <label
                  for="bike_name"
                  id="email"
                  name="email"
                  class="form-label m-0 text-muted"
                  style="font-size: 14px"
                  >abc@gmail.com</label
                >
              </div>

              <div class="col-md-4 col-4 py-2">
                <label
                  for="bike_name"
                  class="form-label m-0"
                  style="font-size: 15px"
                  >Address</label
                >
              </div>
              <div class="col-md-4 col-4 py-2 text-center">
                <span class="text-muted">:</span>
              </div>
              <div class="col-md-4 col-4 py-2 text-right">
                <label
                  for="bike_name"
                  id="location"
                  name="location"
                  class="form-label m-0 text-muted"
                  style="font-size: 14px"
                  >Ashirwad Nagar</label
                >
              </div>
            </div>
          </div>
        </div>

        <!-- <div style="margin-top: 30px; margin-left: 25px">
          <div
            style="
              margin-top: 10px;
              border-bottom: 1px solid #a3a4a6;
              display: flex;
              justify-content: space-between;
            "
          >
            <h6 style="margin-left: 10px">Vehicle No</h6>
            <label style="margin-right: 10px" id="vehicalNo"></label>
          </div>
          <div
            style="
              margin-top: 10px;
              border-bottom: 1px solid #a3a4a6;
              display: flex;
              justify-content: space-between;
            "
          >
            <h6 style="margin-left: 10px">Kilometer Driven</h6>
            <label style="margin-right: 10px" id="drivenKms"></label>
          </div>
          <div
            style="
              margin-top: 10px;
              border-bottom: 1px solid #a3a4a6;
              display: flex;
              justify-content: space-between;
            "
          >
            <h6 style="margin-left: 10px">Insurance Status/Validity</h6>
            <label style="margin-right: 10px" id="insurance"></label>
          </div>
        </div> -->
      </div>

      <form action="">
        <div class="row d-flex justify-content-between">
          <div class="col-lg-12 mb-4">
            <div>
              <div
                class="row bg-white shadow-lg py-2"
                style="border-radius: 7px; font-family: 'Poppins', sans-serif"
              >

                <div class="col-md-4 col-4 py-2">
                  <label
                    for="bike_name"
                    class="form-label m-0"
                    style="font-size: 15px"
                    >Registration State No</label
                  >
                </div>
                <div class="col-md-4 col-4 py-2 text-center">
                  <span class="text-muted">:</span>
                </div>
                <div class="col-md-4 col-4 py-2 text-right">
                  <label
                    for="bike_name"
                    id="state"
                    name="state"
                    class="form-label m-0 text-muted"
                    style="font-size: 14px"
                    >Rajasthan</label
                  >
                </div>

                <div class="col-md-4 col-4 py-2">
                  <label
                    for="bike_name"
                    class="form-label m-0"
                    style="font-size: 15px"
                    >District</label
                  >
                </div>
                <div class="col-md-4 col-4 py-2 text-center">
                  <span class="text-muted">:</span>
                </div>
                <div class="col-md-4 col-4 py-2 text-right">
                  <label
                    for="bike_name"
                    id="district"
                    name="district"
                    class="form-label m-0 text-muted"
                    style="font-size: 14px"
                    >Ludhiyana</label
                  >
                </div>

                <div class="col-md-4 col-4 py-2">
                  <label
                    for="bike_name"
                    class="form-label m-0"
                    style="font-size: 15px"
                    >Vehicle No</label
                  >
                </div>
                <div class="col-md-4 col-4 py-2 text-center">
                  <span class="text-muted">:</span>
                </div>
                <div class="col-md-4 col-4 py-2 text-right">
                  <label
                    for="bike_name"
                    id="vehicalNo"
                    name="vehicalNo"
                    class="form-label m-0 text-muted"
                    style="font-size: 14px"
                    >MH-39 EB7890</label
                  >
                </div>

                <div class="col-md-4 col-4 py-2">
                  <label
                    for="bike_name"
                    class="form-label m-0"
                    style="font-size: 15px"
                    >Kilometer Driven</label
                  >
                </div>
                <div class="col-md-4 col-4 py-2 text-center">
                  <span class="text-muted">:</span>
                </div>
                <div class="col-md-4 col-4 py-2 text-right">
                  <label
                    for="bike_name"
                    id="drivenKms"
                    name="drivenKms"
                    class="form-label m-0 text-muted"
                    style="font-size: 14px"
                    >12500</label
                  >
                </div>

                <div class="col-md-4 col-4 py-2">
                  <label
                    for="bike_name"
                    class="form-label m-0"
                    style="font-size: 15px"
                    >Insurance Opted</label
                  >
                </div>
                <div class="col-md-4 col-4 py-2 text-center">
                  <span class="text-muted">:</span>
                </div>
                <div class="col-md-4 col-4 py-2 text-right">
                  <label
                    for="bike_name"
                    id="insurance"
                    name="insurance"
                    class="form-label m-0 text-muted"
                    style="font-size: 14px"
                    >Yes</label
                  >
                </div>

                <div class="col-md-4 col-4 py-2">
                  <label
                    for="bike_name"
                    class="form-label m-0"
                    style="font-size: 15px"
                    >Fuel Type</label
                  >
                </div>
                <div class="col-md-4 col-4 py-2 text-center">
                  <span class="text-muted">:</span>
                </div>
                <div class="col-md-4 col-4 py-2 text-right">
                  <label
                    for="bike_name"
                    id="fuel"
                    name="fuel"
                    class="form-label m-0 text-muted"
                    style="font-size: 14px"
                    >Petrol</label
                  >
                </div>

                <div class="col-md-4 col-4 py-2">
                  <label
                    for="bike_name"
                    class="form-label m-0"
                    style="font-size: 15px"
                    >No of Owner Ship</label
                  >
                </div>
                <div class="col-md-4 col-4 py-2 text-center">
                  <span class="text-muted">:</span>
                </div>
                <div class="col-md-4 col-4 py-2 text-right">
                  <label
                    for="bike_name"
                    id="noOfOwner"
                    name="noOfOwner"
                    class="form-label m-0 text-muted"
                    style="font-size: 14px"
                    >1st Owner</label
                  >
                </div>

                <div class="col-md-4 col-4 py-2">
                  <label
                    for="bike_name"
                    class="form-label m-0"
                    style="font-size: 15px"
                    >RTO</label
                  >
                </div>
                <div class="col-md-4 col-4 py-2 text-center">
                  <span class="text-muted">:</span>
                </div>
                <div class="col-md-4 col-4 py-2 text-right">
                  <label
                    for="bike_name"
                    id="rto"
                    name="rto"
                    class="form-label m-0 text-muted"
                    style="font-size: 14px"
                    >MH 40</label
                  >
                </div>

                <div class="col-md-4 col-4 py-2">
                  <label
                    for="bike_name"
                    class="form-label m-0"
                    style="font-size: 15px"
                    >Status of Bike</label
                  >
                </div>
                <div class="col-md-4 col-4 py-2 text-center">
                  <span class="text-muted">:</span>
                </div>
                <div class="col-md-4 col-4 py-2 text-right">
                  <label
                    for="bike_name"
                    id="statusOfBike"
                    name="statusOfBike"
                    class="form-label m-0 text-muted"
                    style="font-size: 14px"
                    >Sold</label
                  >
                </div>
              </div>
            </div>
          </div>
        </div>
      </form>
    </main>
    <script src="js/adminscript.js"></script>
    <script type="text/javascript">
      function getBikeEnquiryDetails(id) {
        $.ajax({
          type: "GET",
          contentType: "application/json",
          url: "getBikeEnquiryDetailsById?id=" + id,
          success: function (data) {
            const bike1imageUrl = data[0].bike1imageName
              ? "/uploads/" + data[0].bike1imageName
              : "";
            const bike2imageUrl = data[0].bike2imageName
              ? "/uploads/" + data[0].bike2imageName
              : "";
            const bike3imageUrl = data[0].bike3imageName
              ? "/uploads/" + data[0].bike3imageName
              : "";
            const bike4imageUrl = data[0].bike4imageName
              ? "/uploads/" + data[0].bike4imageName
              : "";

            $("#bike1imagePreview").attr("src", bike1imageUrl);
            $("#bike2imagePreview").attr("src", bike2imageUrl);
            $("#bike3imagePreview").attr("src", bike3imageUrl);
            $("#bike4imagePreview").attr("src", bike4imageUrl);

            document.getElementById("vehicalNo").innerText = data[0].vehicalNo;
            document.getElementById("drivenKms").innerText = data[0].drivenKms;
            document.getElementById("insurance").innerText = data[0].insurance;
            document.getElementById("models").innerText = data[0].models;
            document.getElementById("price").innerText = data[0].price;
            document.getElementById("colour").innerText = data[0].colour;
            document.getElementById("year").innerText = data[0].year;
            document.getElementById("sellername").innerText =
              data[0].sellername;
            document.getElementById("phoneNo").innerText = data[0].phoneNo;
            document.getElementById("email").innerText = data[0].email;
            document.getElementById("location").innerText = data[0].location;
          },
          error: function (xhr, status, error) {
            if (xhr.status == 400) {
              console.error("Bad request. Check the request parameters.");
            } else {
              alert("Error Fetching Data");
            }
          },
        });
      }
    </script>

    <script type="text/javascript">
      function closeAndRedirect() {
        window.location.href = "enquiry";
      }
    </script>

    <script
      src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.11.8/dist/umd/popper.min.js"
      integrity="sha384-I7E8VVD/ismYTF4hNIPjVp/Zjvgyol6VFvRkX/vR+Vc4jQkC+hVqc2pM8ODewa9r"
      crossorigin="anonymous"
    ></script>
    <script
      src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.min.js"
      integrity="sha384-0pUGZvbkm6XF6gxjEnlmuGrJXVbNuzT9qBBavbLwCsOGabYfZo0T0to5eqruptLy"
      crossorigin="anonymous"
    ></script>
    <script src="./adminscript.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/apexcharts"></script>

    <script>
      document.addEventListener("DOMContentLoaded", function () {
        const largeImage = document.querySelector(".largeimg");

        const thumbnails = document.querySelectorAll(".smallimg");

        console.log(thumbnails);

        if (thumbnails.length > 0) {
          thumbnails.forEach((thumbnail) => {
            thumbnail.addEventListener("click", function () {
              const newSrc = thumbnail.getAttribute("src");
              largeImage.setAttribute("src", newSrc);
            });
          });
        } else {
          console.error(
            "No thumbnails found. Check the selector or HTML structure."
          );
        }
      });
    </script>
  </body>
</html>
