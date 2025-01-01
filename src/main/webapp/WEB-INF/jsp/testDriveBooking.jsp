<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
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
      href="https://cdn.jsdelivr.net/npm/bootstrap@4.0.0/dist/css/bootstrap.min.css"
      integrity="sha384-Gn5384xqQ1aoWXA+058RXPxPg6fy4IWvTNh0E263XmFcJlSAwiGgFAW/dAiS6JXm"
      crossorigin="anonymous"
    />
    <link
      rel="stylesheet"
      href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css"
    />
    <title>Admin Dashboard</title>
    <link rel="stylesheet" href="css/admin.css" />
  </head>
  <body>
    <jsp:include page="sidenav.jsp"></jsp:include>
    <jsp:include page="header.jsp"></jsp:include>
    <main id="main" class="main">
      <div class="pagetitle">
        <h1>Test Drive Booking Data</h1>
        <nav>
          <ol class="breadcrumb">
            <li class="breadcrumb-item">
              <a href="/">
                <i class="fa-solid fa-tag"></i>
              </a>
            </li>
            <li class="breadcrumb-item action">Test Drive Booking Data</li>
          </ol>
        </nav>
      </div>
     
      <div class="row">
       <div class="col-lg-2">
            <div class="d-flex flex-column formFields">
              <label for="">Universal Search</label>
              <input
                type="text"
                name="input"
                id="input"
                placeholder="Search"
                oninput="filterTable();"
              />
            </div>
            </div>
    <!--     <div class="col-lg-2">
          <div class="d-flex flex-column formFields">
            <label for="">Enter Name</label>
            <input
              type="text"
              name=""
              id="searchSeller"
              placeholder="Search By Seller"
              oninput="searchByColumn(2, 'searchSeller');"
            />
          </div>
        </div>
        <div class="col-lg-2">
          <div class="d-flex flex-column formFields">
            <label for="">Enter Name</label>
            <input
              type="text"
              name=""
              id="searchYear"
              placeholder="Search By Year"
              oninput="searchByColumn(3, 'searchYear');"
            />
          </div>
        </div>
        <div class="col-lg-2">
          <div class="d-flex flex-column formFields">
            <label for="">Enter Name</label>
            <input
              type="text"
              name=""
              id="searchPrice"
              placeholder="Search By Price"
              oninput="searchByColumn(4, 'searchPrice');"
            />
          </div>
        </div> -->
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
                      <th>UserId</th>
                      <th>mobileNo</th>
                      <th>bikeId</th>
                      <th>bikeBrand</th>
                      <th>bikeModel</th>
                      <th>bikeVerient</th>
                      <th>bikePricet</th>
                      <th>bikeOwnerMobileNo</th>
                    </tr>
                  </thead>
                   <tbody
                    style="font-family: 'Poppins', sans-serif"
                    id="tableBodySeller"
                  ></tbody>
                </table>
              </div>
            </div>
          </div>
        </div>
      </div>
    </main>
  </body>
   <script src="js/testDriveBooking.js"></script>
  <script src="js/adminscript.js"></script>
</html>
