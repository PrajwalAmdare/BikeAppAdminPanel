<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
  <head>
    <meta charset="ISO-8859-1" />
    <title>Bike Registered</title>
    <link rel="stylesheet" type="text/css" href="css/admin.css" />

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
          <h1>Bikes Registered</h1>
          <nav>
            <ol class="breadcrumb">
              <li class="breadcrumb-item">
                <a href="/">
                  <i class="fa-regular fa-id-card"></i>
                </a>
              </li>
              <li class="breadcrumb-item action">Bikes Registered</li>
            </ol>
          </nav>
        </div>
        <!-- <div
					style="display: flex; justify-content: space-between; flex-wrap: wrap;">
					<div style="margin-left: 20px;">
						<h6 style="display: inline-block; font-size: 14px">Records</h6>
						<select
							style="padding: 10px; width: 70px; border-radius: 7px; height: 40px">
							<option>1</option>
							<option>2</option>
							<option>3</option>
						</select>
					</div>
					<div style="margin-right: 20px;">
						<div style="display: inline;">
							<input type="text" placeholder="Search" name="input" id="input"
								style="background: none; border: none; outline: none; border-bottom: 2px solid grey; padding: 12px;" oninput="filterTable();">
							<span class="fa-solid fa-magnifying-glass iconmag"></span>
						</div>
					</div>
				</div> -->
        <div class="row">
          <div class="col-lg-1">
            <div class="d-flex flex-column formFields">
              <label for="exampleFormControlSelect1">Records</label>
              <select
                class="form-control selectField"
                id="exampleFormControlSelect1"
              >
                <option>1</option>
                <option>2</option>
                <option>3</option>
                <option>4</option>
                <option>5</option>
              </select>
            </div>
          </div>
          <div class="col-lg-2">
            <div class="d-flex flex-column formFields">
              <label for="">Search</label>
              <input
                type="text"
                name="input"
                id="input"
                placeholder="Search"
                oninput="filterTable();"
              />
            </div>
          </div>
        </div>
        <div class="dashboard mt-5">
          <div class="row">
            <div class="col-lg-12">
              <div class="card recent-sales overflow-auto">
                <div
                  class="card-body p-0"
                  style="height: 300px; width: 100%; overflow: auto"
                >
                  <table class="table table-borderless datatable">
                    <thead
                      class="table-light"
                      style="position: sticky; top: 0; left: 0"
                    >
                      <tr style="font-family: 'Poppins', sans-serif">
                        <th>Sr No</th>
                        <th>Vehicle</th>
                        <th>Customer</th>
                        <th>Year of Purchase</th>
                        <th>Price</th>
                        <th>Mobile No</th>
                        <th>Show More Details</th>
                      </tr>
                    </thead>
                    <tbody class="tablebody" id="tableBodySeller">
                      <div
                        class="modal fade"
                        id="staticBackdrop"
                        data-bs-backdrop="static"
                        data-bs-keyboard="false"
                        tabindex="-1"
                        aria-labelledby="staticBackdropLabel"
                        aria-hidden="true"
                      >
                        <div class="modal-dialog" style="max-width: 70%">
                          <div class="modal-content" style="width: 100%">
                            <div class="modal-header">
                              <h1
                                class="modal-title fs-5"
                                id="staticBackdropLabel"
                              >
                                Bike Details
                              </h1>
                              <!-- <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button> -->
                            </div>
                            <div class="container2" style="grid-gap: 30px">
                              <div style="margin-top: 20px">
                                <div class="image-gallery" id="gallery3">
                                  <div
                                    style="
                                      display: flex;
                                      justify-content: center;
                                      align-items: center;
                                    "
                                    class="big-image"
                                  >
                                    <img
                                      src="../../uploads/100.jpg"
                                      id="bike1imagePreview"
                                      name=""
                                      alt="Big Image"
                                      class="prevImage"
                                      style="
                                        width: 400px;
                                        height: 200px;
                                        margin-left: 40px;
                                      "
                                    />
                                  </div>
                                  <div
                                    style="
                                      display: flex;
                                      flex-wrap: wrap;
                                      gap: 10px;
                                      margin-top: 20px;
                                    "
                                    class="thumbnails"
                                  >
                                    <div
                                      style="
                                        box-shadow: 1px 2px 1px
                                          rgb(212, 209, 209);
                                        border-radius: 7px;
                                      "
                                      class="thumbnail"
                                      onclick="changeImage('../../uploads/100.jpg', this)"
                                    >
                                      <img
                                        src="../../uploads/100.jpg"
                                        id="bike1imagePreview"
                                        name=""
                                        alt="3501"
                                        style="padding: 5px"
                                      />
                                    </div>
                                    <div
                                      style="
                                        box-shadow: 1px 2px 1px
                                          rgb(212, 209, 209);
                                        border-radius: 7px;
                                      "
                                      class="thumbnail"
                                      onclick="changeImage('../../uploads/100.jpg', this)"
                                    >
                                      <img
                                        src="../../uploads/100.jpg"
                                        id="bike2imagePreview"
                                        name=""
                                        alt="3502"
                                        style="padding: 5px"
                                      />
                                    </div>
                                    <div
                                      style="
                                        box-shadow: 1px 2px 1px
                                          rgb(212, 209, 209);
                                        border-radius: 7px;
                                      "
                                      class="thumbnail"
                                      onclick="changeImage('../../uploads/103.jpg', this)"
                                    >
                                      <img
                                        src="../../uploads/103.jpg"
                                        id="bike3imagePreview"
                                        name=""
                                        alt="3501"
                                        style="padding: 5px"
                                      />
                                    </div>
                                    <div
                                      style="
                                        box-shadow: 1px 2px 1px
                                          rgb(212, 209, 209);
                                        border-radius: 7px;
                                      "
                                      class="thumbnail"
                                      onclick="changeImage('../../uploads/102.jpg', this)"
                                    >
                                      <img
                                        src="../../uploads/102.jpg"
                                        id="bike4imagePreview"
                                        name=""
                                        alt="3502"
                                        style="padding: 5px"
                                      />
                                    </div>
                                  </div>
                                </div>

                                <div
                                  style="margin-top: 30px; margin-left: 25px"
                                >
                                  <div
                                    style="
                                      border-bottom: 1px solid #a3a4a6;
                                      display: flex;
                                      justify-content: space-between;
                                    "
                                  >
                                    <h6 style="margin-left: 10px">Engine No</h6>
                                    <label
                                      style="margin-right: 10px"
                                      id="engineNo"
                                      name=""
                                    ></label>
                                  </div>
                                  <div
                                    style="
                                      margin-top: 10px;
                                      border-bottom: 1px solid #a3a4a6;
                                      display: flex;
                                      justify-content: space-between;
                                    "
                                  >
                                    <h6 style="margin-left: 10px">
                                      Chassis No
                                    </h6>
                                    <label
                                      style="margin-right: 10px"
                                      id="chassisNo"
                                      name=""
                                    ></label>
                                  </div>
                                  <div
                                    style="
                                      margin-top: 10px;
                                      border-bottom: 1px solid #a3a4a6;
                                      display: flex;
                                      justify-content: space-between;
                                    "
                                  >
                                    <h6 style="margin-left: 10px">
                                      Registration State
                                    </h6>
                                    <label
                                      style="margin-right: 10px"
                                      id="regState"
                                      name=""
                                    ></label>
                                  </div>
                                  <div
                                    style="
                                      margin-top: 10px;
                                      border-bottom: 1px solid #a3a4a6;
                                      display: flex;
                                      justify-content: space-between;
                                    "
                                  >
                                    <h6 style="margin-left: 10px">
                                      Vehicle No
                                    </h6>
                                    <label
                                      style="margin-right: 10px"
                                      id="vehicalNo"
                                      name=""
                                    >
                                    </label>
                                  </div>
                                  <div
                                    style="
                                      margin-top: 10px;
                                      border-bottom: 1px solid #a3a4a6;
                                      display: flex;
                                      justify-content: space-between;
                                    "
                                  >
                                    <h6 style="margin-left: 10px">
                                      Kilometer Driven
                                    </h6>
                                    <label
                                      style="margin-right: 10px"
                                      id="drivenKms"
                                      name=""
                                    ></label>
                                  </div>
                                </div>
                              </div>
                              <div style="margin-top: 20px">
                                <div>
                                  <label
                                    style="
                                      padding-bottom: 20px;
                                      font-size: 36px;
                                      font-weight: 500;
                                    "
                                    id="brand"
                                    name=""
                                    >Royal Enfield</label
                                  ><label
                                    style="
                                      font-size: 36px;
                                      font-weight: 500;
                                      margin-left: 10px;
                                    "
                                    id="models"
                                    name=""
                                    >Classic 350</label
                                  >
                                  <h3>
                                    <span style="color: #0274be">Price:</span>
                                    <label id="price" name="price"></label>
                                  </h3>
                                </div>
                                <div
                                  style="
                                    display: flex;
                                    line-height: 5px;
                                    justify-content: space-around;
                                    margin-right: 30px;
                                    padding: 5px;
                                    align-items: center;
                                    border: 1px solid #a3a4a6;
                                    border-radius: 7px;
                                    margin-top: 20px;
                                  "
                                >
                                  <div
                                    style="
                                      border-right: 1px solid #a3a4a6;
                                      padding-right: 8%;
                                    "
                                  >
                                    <h6 style="font-size: 15px; color: #0274be">
                                      Color
                                    </h6>
                                    <label id="colour" name=""></label>
                                  </div>
                                  <div
                                    style="
                                      border-right: 1px solid #a3a4a6;
                                      padding-right: 8%;
                                    "
                                  >
                                    <h6 style="font-size: 15px; color: #0274be">
                                      Millage
                                    </h6>
                                    <label id="milliage" name=""></label>
                                  </div>
                                  <div
                                    style="
                                      border-right: 1px solid #a3a4a6;
                                      padding-right: 8%;
                                    "
                                  >
                                    <h6 style="font-size: 15px; color: #0274be">
                                      Purchase Year
                                    </h6>
                                    <label id="year" name=""></label>
                                  </div>
                                </div>
                                <div
                                  style="
                                    margin-top: 40px;
                                    box-shadow: 1px 2px 1px rgb(212, 209, 209);
                                    width: 90%;
                                    font-size: 13px;
                                  "
                                >
                                  <div>
                                    <h2 style="margin-top: 30px">
                                      Seller Details
                                    </h2>
                                    <ul>
                                      <li>
                                        <label
                                          style="
                                            display: inline-block;
                                            width: 90px;
                                          "
                                          >Name: </label
                                        ><label id="sellername" name=""></label>
                                      </li>

                                      <li>
                                        <label
                                          style="
                                            display: inline-block;
                                            width: 90px;
                                          "
                                          >Mobile No: </label
                                        ><label id="phoneNo" name=""></label>
                                      </li>
                                      <li>
                                        <label
                                          style="
                                            display: inline-block;
                                            width: 90px;
                                          "
                                          >Email Id: </label
                                        ><label id="email" name=""></label>
                                      </li>
                                      <li>
                                        <label
                                          style="
                                            display: inline-block;
                                            width: 90px;
                                          "
                                          >Address: </label
                                        ><label id="location" name=""> </label>
                                      </li>
                                    </ul>
                                  </div>
                                </div>
                              </div>
                            </div>
                            <div class="modal-footer">
                              <button
                                type="button"
                                class="btn btn-secondary"
                                data-bs-dismiss="modal"
                              >
                                Close
                              </button>
                            </div>
                          </div>
                        </div>
                      </div>
                    </tbody>
                  </table>
                </div>
              </div>
            </div>
          </div>
        </div>
      </main>
    <script src="js/adminscript.js"></script>
    <script src="js/register.js"></script>
  </body>
</html>
