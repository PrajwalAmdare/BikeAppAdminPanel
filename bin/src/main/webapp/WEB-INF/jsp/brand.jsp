<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
  <head>
    <meta charset="ISO-8859-1" />
    <title>Add Brand</title>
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

  <body>
    <jsp:include page="sidenav.jsp"></jsp:include>
    <jsp:include page="header.jsp"></jsp:include>
    <main id="main" class="main">
      <!-- <div class="container1">
				<h1
					style="padding-top: 50px; margin-bottom: 30px; text-align: center; font-weight: 600; font-size: 30px">BRAND
					MASTER</h1>
				<div>
				<form id="formid">
					<div class="mastercont2" style="margin-left: 20px; margin-right: 20px">
						<div style="display: flex; flex-direction: column;">
							<label style="font-size: 13px; margin-bottom: 7px">Enter
								Brand</label> <input id="brand" name="brand" type="text" required="required"
								style="padding: 10px; border-radius: 5px; border: 1px solid #bfb8b8">
						</div>
						<div style="display: flex; flex-direction: column;">
							<label style="font-size: 13px; margin-bottom: 7px">Enter
								Model</label> <input id="model" name="model" type="text" required="required"
								style="padding: 10px; border-radius: 5px; border: 1px solid #bfb8b8">
						</div>
						<div style="display: flex; flex-direction: column;">
							<label style="font-size: 13px; margin-bottom: 7px">Enter
								Variant</label> <input id="veriant" name="veriant" type="text" required="required"
								style="padding: 10px; border-radius: 5px; border: 1px solid #bfb8b8">
						</div>
					</div>
					<div
						style="margin-top: 50px; display: flex; justify-content: center;">
						<button id="saveBtn"
							style="border-radius: 5px; width: 100px; color: #fff; border: none; padding: 10px; background-color: #4c8aed">Save</button>
					</div>
					</form>
				</div>
				<div class='TableContainer'>
					<div class="tablestyle">
						<table class='MainTable'>
							<thead class='tableheading'>
								<tr>
									<th>Sr No</th>
									<th>Brand</th>
									<th>Model</th>
									<th>Variant</th>
									<th>Action</th>
								</tr>
							</thead>
							<tbody class='tablebody' id="tablebodydata">
				
							</tbody>
						</table>
					</div>
				</div>
				
			</div> -->
      <div class="pagetitle">
        <h1>Brand Master</h1>
        <nav>
          <ol class="breadcrumb">
            <li class="breadcrumb-item">
              <a href="brand">
                <i class="fa-brands fa-bandcamp"></i>
              </a>
            </li>
            <li class="breadcrumb-item action">Brand Master</li>
          </ol>
        </nav>
      </div>
      <form id="formid">
        <div class="row">
          <!-- <div class="col-lg-3">
            <div class="d-flex flex-column formFields">
              <label for="">Enter Brand</label>
              <input type="text" name="brand" id="brand" required="required" placeholder="Enter Brand Name" />
            </div>
          </div> -->
          <div class="col-lg-3">
            <div class="d-flex flex-column formFields">
              <label>Fuel Type</label>
              <select
                class="form-control selectField"
                id="fuelType"
                name="fuelType"
                required="required"
              >
                <option>Select Fuel Type</option>
                <option value="Petrol">Petrol</option>
                <option value="Electric(EV)">Electric (EV)</option>
              </select>
            </div>
          </div>

          <!-- <div class="col-lg-3">
            <div class="d-flex flex-column formFields">
              <label>Brand</label>
              <select
                class="form-control selectField"
                
                required="required"
              >
                <option>Select Brand</option>
                <option>Hero</option>
                <option>Honda</option>
              </select>
            </div>
          </div> -->

          <div class="col-lg-3">
            <div class="d-flex flex-column formFields">
              <label for="">Enter Brand</label>
              <input
                type="text"
                id="brand"
                name="brand"
                required="required"
                placeholder="Enter Brand"
              />
            </div>
          </div>
          <div class="col-lg-3">
              <button id="saveBtn" class="btnStyle bg-primary mt-4">Save</button>
            </div>
        </div>

        <div class="row mt-5">
          <div class="col-lg-3">
            <div class="d-flex flex-column formFields">
              <!-- <label for="">Enter Brand</label> -->
              <input
                type="text"
                name="search" id="search" oninput="filterTable();"
                required="required"
                placeholder="Search..."
              />
            </div>
          </div>
        </div>
        <div class="dashboard">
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
                        <th scope="col">Sr No</th>
                        <th scope="col">Fuel Type</th>
                        <th scope="col">Brand</th>
                        <th scope="col">Action</th>
                      </tr>
                    </thead>
                    <!-- <tbody id="tablebodydata" style="font-family: 'Poppins', sans-serif;">

								</tbody> -->
                    <tbody id="tablebodydata" style="font-family: 'Poppins', sans-serif"></tbody>
                  </table>
                </div>
              </div>
            </div>
          </div>
        </div>
      </form>
    </main>
    <script src="js/adminscript.js"></script>
    <script src="js/master.js"></script>
  </body>
</html>
