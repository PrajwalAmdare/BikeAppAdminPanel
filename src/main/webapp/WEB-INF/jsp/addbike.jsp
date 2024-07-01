<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
  <head>
    <meta charset="ISO-8859-1" />
    <title>Add Own Bike</title>
    <link rel="stylesheet" href="css/admin.css" />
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

  <style>
    .select-btn1, .select-btn2, .select-btn3, .select-btn4 {
      display: flex;
      justify-content: space-between;
      align-items: center;
      padding: 8px;
      border: 1px solid rgb(224, 224, 224);
      font-family: "Poppins", sans-serif;
      cursor: pointer;
      border-radius: 5px;
      font-size: 14px;
      color: rgb(110, 110, 110);
      transition: all 0.8s ease-in-out linear;
    }

    .content {
      position: absolute;
      top: 100%;
      left: 0;
      right: 0;
      background-color: #fff;
      border: 1px solid #ccc;
      display: none;
      z-index: 999;
    }

    .search {
      display: flex;
      align-items: center;
      padding: 10px;
    }

    .search input {
      width: 100%;
      padding: 5px;
    }

    .options {
      max-height: 200px;
      overflow-y: auto;
      list-style: none;
      padding: 0;
      margin: 0;
    }

    .options li {
      padding: 10px;
      cursor: pointer;
    }

    .options li:hover {
      background-color: #f0f0f0;
    }
  </style>

  <body>
    <jsp:include page="sidenav.jsp"></jsp:include>
    <jsp:include page="header.jsp"></jsp:include>
    <main id="main" class="main">
      <div class="pagetitle">
        <h1>Add Own Bike</h1>
        <nav>
          <ol class="breadcrumb">
            <li class="breadcrumb-item">
              <a href="/">
                <i class="fa-regular fa-address-book"></i>
              </a>
            </li>
            <li class="breadcrumb-item action">Add Own Bike</li>
          </ol>
        </nav>
      </div>
      <div>
        <form id="formid">
          <div class="row">
            <div class="col-lg-3">
              <div class="d-flex flex-column formFields">
                <label for="">Enter Vehicle No</label>
                <input
                  type="text"
                  name="vehicalNo"
                  id="vehicalNo"
                  required="required"
                  placeholder="Enter Vehicle No"
                />
              </div>
            </div>

            <div class="col-lg-3">
              <div class="d-flex flex-column formFields">
                <label for="">Enter Location</label>
                <input
                  type="text"
                  name="location"
                  id="location"
                  required="required"
                  placeholder="Enter Location"
                />
              </div>
            </div>

            <div class="col-lg-3">
              <div class="d-flex flex-column formFields">
                <label for="">Enter Color</label>
                <input
                  type="text"
                  name="colour"
                  id="colour"
                  required="required"
                  placeholder="Enter Color"
                />
              </div>
            </div>

            <div class="col-lg-3">
              <div class="d-flex flex-column formFields">
                <label for="">Enter Price</label>
                <input
                  type="text"
                  name="price"
                  id="price"
                  required="required"
                  placeholder="Enter Price"
                />
              </div>
            </div>

            <div class="col-lg-3">
              <div class="d-flex flex-column formFields" style="margin-bottom: 30px">
                <label>Fuel Type</label>
                <div class="position-relative">
                  <div class="select-btn1">
                    <span>Select Item</span>
                    <i class="fa-solid fa-caret-down"></i>
                  </div>
                  <div class="content">
                    <div class="search">
                      <input type="text" class="m-0" />
                    </div>
                    <ul class="options">
                      <li>apple</li>
                      <li>apple</li>
                      <li>apple</li>
                      <li>apple</li>
                    </ul>
                  </div>
                </div>
              </div>
            </div>

            <div class="col-lg-3">
              <div class="d-flex flex-column formFields" style="margin-bottom: 30px">
                <label>Brand</label>
                <div class="position-relative">
                  <div class="select-btn2">
                    <span>Select Brand</span>
                    <i class="fa-solid fa-caret-down"></i>
                  </div>
                  <div class="content">
                    <div class="search">
                      <input type="text" class="m-0" />
                    </div>
                    <ul class="options">
                      <li>apple</li>
                      <li>apple</li>
                      <li>apple</li>
                      <li>apple</li>
                    </ul>
                  </div>
                </div>
              </div>
            </div>

            <div class="col-lg-3">
              <div class="d-flex flex-column formFields" style="margin-bottom: 30px">
                <label>Model</label>
                <div class="position-relative">
                  <div class="select-btn3">
                    <span>Select Model</span>
                    <i class="fa-solid fa-caret-down"></i>
                  </div>
                  <div class="content">
                    <div class="search">
                      <input type="text" class="m-0" />
                    </div>
                    <ul class="options">
                      <li>apple</li>
                      <li>apple</li>
                      <li>apple</li>
                      <li>apple</li>
                    </ul>
                  </div>
                </div>
              </div>
            </div>

            <div class="col-lg-3">
              <div class="d-flex flex-column formFields" style="margin-bottom: 30px">
                <label>Variant</label>
                <div class="position-relative">
                  <div class="select-btn4">
                    <span>Select Variant</span>
                    <i class="fa-solid fa-caret-down"></i>
                  </div>
                  <div class="content">
                    <div class="search">
                      <input type="text" class="m-0" />
                    </div>
                    <ul class="options">
                      <li>apple</li>
                      <li>apple</li>
                      <li>apple</li>
                      <li>apple</li>
                    </ul>
                  </div>
                </div>
              </div>
            </div>

            <div class="col-lg-3">
              <div
                class="d-flex flex-column formFields"
                style="margin-bottom: 30px"
              >
                <label>Brand</label>
                <select
                  class="form-control selectField"
                  id="brand"
                  name="brand"
                  onchange="getModelAccordingToBrand();"
                  required="required"
                >
                  <option>Select Brand</option>
                </select>
              </div>
            </div>

            <div class="col-lg-3">
              <div
                class="d-flex flex-column formFields"
                style="margin-bottom: 30px"
              >
                <label>Model</label>
                <select
                  class="form-control selectField"
                  id="models"
                  name="models"
                  onchange="getVariantAccordingToModel();"
                  required="required"
                >
                  <option>Select Model</option>
                </select>
              </div>
            </div>

            <div class="col-lg-3">
              <div
                class="d-flex flex-column formFields"
                style="margin-bottom: 30px"
              >
                <label>Variant</label>
                <select
                  class="form-control selectField"
                  id="veriant"
                  name="veriant"
                  required="required"
                  readonly
                >
                  <option>Select Variant</option>
                </select>
              </div>
            </div>

            <div class="col-lg-3">
              <div class="d-flex flex-column formFields">
                <label for="">Enter Year Of Purchase</label>
                <input
                  type="text"
                  name="year"
                  id="year"
                  required="required"
                  placeholder="Enter Year"
                />
              </div>
            </div>

            <div class="col-lg-3">
              <div class="d-flex flex-column formFields">
                <label for="">Enter Driven Kilometers</label>
                <input
                  type="text"
                  name="drivenKms"
                  id="drivenKms"
                  required="required"
                  placeholder="Enter Driven Kilometers"
                />
              </div>
            </div>

            <div class="col-lg-3">
              <div class="d-flex flex-column formFields">
                <label for="">Insurance Validation</label>
                <select
                  id="insurance"
                  name="insurance"
                  required="required"
                  class="form-control selectField"
                >
                  <option value="yes">Yes</option>
                  <option value="no">No</option>
                </select>
              </div>
            </div>

            <div class="col-lg-3">
              <div class="d-flex flex-column formFields">
                <label for="">Fuel</label>
                <select
                  id="fuel"
                  name="fuel"
                  required="required"
                  class="form-control selectField"
                >
                  <option value="Petrol">Petrol</option>
                  <option value="Electric">Electric</option>
                </select>
              </div>
            </div>

            <div class="col-lg-3">
              <div class="d-flex flex-column formFields">
                <label for="">No.Of Owner</label>
                <select
                  id="fuel"
                  name="fuel"
                  required="required"
                  class="form-control selectField"
                >
                  <option value="1st Ownership">1st Ownership</option>
                  <option value="2nd Ownership">2nd Ownership</option>
                  <option value="3rd Ownership">3rd Ownership and Above</option>
                </select>
              </div>
            </div>

            <div class="col-lg-3">
              <div class="d-flex flex-column formFields">
                <label for="">Enter RTO</label>
                <input id="rto" name="rto" type="text" required="required" />
              </div>
            </div>

            <div class="col-lg-3">
              <div class="d-flex flex-column formFields">
                <label for="">Select State</label>
                <select
                  id="state"
                  name="state"
                  required="required"
                  onchange="getDistrictAccordingToState();"
                  class="form-control selectField"
                >
                  <option value="">Select State</option>
                </select>
              </div>
            </div>

            <div class="col-lg-3">
              <div class="d-flex flex-column formFields">
                <label for="">Select District</label>
                <select
                  id="district"
                  name="district"
                  required="required"
                  class="form-control selectField"
                >
                  <option value="">Select District</option>
                </select>
              </div>
            </div>
          </div>

          <div class="row mt-4">
            <div class="col-lg-3 mb-5">
              <label
                for=""
                style="
                  font-size: 14px;
                  font-family: 'Poppins', sans-serif;
                  font-weight: 500;
                  margin-bottom: 5px;
                  color: rgb(110, 110, 110);
                "
                >Bike Front View</label
              >
              <label for="bike1image" id="drop-area">
                <input
                  type="file"
                  accept="image/*"
                  name="bike1image"
                  id="bike1image"
                  hidden="hidden"
                  onchange="bike1Preview();"
                  style="background-size: cover; background-repeat: no-repeat"
                />
                <div id="img-view">
                  <img
                    src="uploads/upload.jpg"
                    alt="upload_icon"
                    id="bike1imagePreview"
                  />
                  <!-- <p id="upload-text"
                    style="font-size: 12px; margin-top: 15px"
                    class="text-muted"
                  >
                    Drag and drop or Choose File to upload the image
                  </p> -->
                </div>
              </label>
            </div>

            <div class="col-lg-3 mb-5">
              <label
                for=""
                style="
                  font-size: 14px;
                  font-family: 'Poppins', sans-serif;
                  font-weight: 500;
                  margin-bottom: 5px;
                  color: rgb(110, 110, 110);
                "
                >Bike Back View</label
              >
              <label for="bike2image" id="drop-area">
                <input
                  type="file"
                  accept="image/*"
                  name="bike2image"
                  id="bike2image"
                  hidden="hidden"
                  onchange="bike2Preview();"
                  style="background-size: cover; background-repeat: no-repeat"
                />
                <div id="img-view">
                  <img
                    src="uploads/upload.jpg"
                    alt="upload_icon"
                    id="bike2imagePreview"
                  />
                  <!-- <p
                    style="font-size: 12px; margin-top: 15px"
                    class="text-muted"
                  >
                    Drag and drop or Choose File to upload the image
                  </p> -->
                </div>
              </label>
            </div>
            <div class="col-lg-3 mb-5">
              <label
                for=""
                style="
                  font-size: 14px;
                  font-family: 'Poppins', sans-serif;
                  font-weight: 500;
                  margin-bottom: 5px;
                  color: rgb(110, 110, 110);
                "
                >Bike Left View</label
              >
              <label for="bike3image" id="drop-area">
                <input
                  type="file"
                  accept="image/*"
                  name="bike3image"
                  id="bike3image"
                  hidden="hidden"
                  onchange="bike3Preview();"
                  style="background-size: cover; background-repeat: no-repeat"
                />
                <div id="img-view">
                  <img
                    src="uploads/upload.jpg"
                    alt="upload_icon"
                    id="bike3imagePreview"
                  />
                  <!-- <p
                    style="font-size: 12px; margin-top: 15px"
                    class="text-muted"
                  >
                    Drag and drop or Choose File to upload the image
                  </p> -->
                </div>
              </label>
            </div>
            <div class="col-lg-3 mb-5">
              <label
                for=""
                style="
                  font-size: 14px;
                  font-family: 'Poppins', sans-serif;
                  font-weight: 500;
                  margin-bottom: 5px;
                  color: rgb(110, 110, 110);
                "
                >Bike Right View</label
              >
              <label for="bike4image" id="drop-area">
                <input
                  type="file"
                  accept="image/*"
                  name="bike4image"
                  id="bike4image"
                  hidden="hidden"
                  onchange="bike4Preview();"
                  style="background-size: cover; background-repeat: no-repeat"
                />
                <div id="img-view">
                  <img
                    src="uploads/upload.jpg"
                    alt="upload_icon"
                    id="bike4imagePreview"
                  />
                  <!-- <p
                    style="font-size: 12px; margin-top: 15px"
                    class="text-muted"
                  >
                    Drag and drop or Choose File to upload the image
                  </p> -->
                </div>
              </label>
            </div>
          </div>
          <div class="row">
            <div class="col-12 text-center">
              <button id="saveBtn" class="btnStyle bg-primary">Save</button>
            </div>
          </div>
        </form>
      </div>
    </main>
    <script src="js/adminscript.js"></script>
    <script src="js/addbike.js"></script>

    <script>
      $(document).ready(function () {
        $(".select-btn1").click(function () {
          $(".content").toggle();
        });

        $(".select-btn2").click(function () {
          $(".content").toggle();
        });

        $(".select-btn3").click(function () {
          $(".content").toggle();
        });

        $(".select-btn4").click(function () {
          $(".content").toggle();
        });
      });
    </script>
  </body>
</html>
