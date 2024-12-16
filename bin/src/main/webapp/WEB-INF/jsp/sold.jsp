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
          <h1>Bikes Sold</h1>
          <nav>
            <ol class="breadcrumb">
              <li class="breadcrumb-item">
                <a href="/">
                  <i class="fa-brands fa-sellcast"></i>
                </a>
              </li>
              <li class="breadcrumb-item action">Bikes Sold</li>
            </ol>
          </nav>
        </div>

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
                        <th>Buyer</th>
                        <th>Seller</th>
                        <th>Price</th>
                        <th>Date of Bike Sold</th>
                      </tr>
                    </thead>
                    <tbody class="tablebody" id="tableBodySold"></tbody>
                  </table>
                </div>
              </div>
            </div>
          </div>
        </div>
      </main>
    <script src="js/adminscript.js"></script>
    <script src="js/bikeSold.js"></script>
  </body>
</html>
