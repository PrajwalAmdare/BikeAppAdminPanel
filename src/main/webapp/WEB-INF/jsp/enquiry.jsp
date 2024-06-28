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
        <h1>Enquiry for Sale</h1>
        <nav>
          <ol class="breadcrumb">
            <li class="breadcrumb-item">
              <a href="/">
                <i class="fa-solid fa-tag"></i>
              </a>
            </li>
            <li class="breadcrumb-item action">Enquiry for Sale</li>
          </ol>
        </nav>
      </div>
      <!-- <div
          style="display: flex; justify-content: space-between; flex-wrap: wrap"
        >
          <div style="margin-left: 20px">
            <h6 style="display: inline-block; font-size: 14px">Records</h6>
            <select
              style="
                padding: 10px;
                width: 70px;
                border-radius: 7px;
                height: 40px;
              "
            >
              <option>1</option>
              <option>2</option>
              <option>3</option>
            </select>
          </div> -->
      <!-- Search by Brand -->
      <!-- <div style="margin-right: 20px">
            <div style="display: inline">
              <input
                type="text"
                placeholder="Search By Brand"
                id="searchBrand"
                style="
                  background: none;
                  border: none;
                  outline: none;
                  border-bottom: 2px solid grey;
                  padding: 12px;
                "
                oninput="searchByColumn(1, 'searchBrand');"
              />
              <span class="fa-solid fa-magnifying-glass iconmag"></span>
            </div>
          </div> -->

      <!-- Search by Seller -->
      <!-- <div style="margin-right: 20px">
            <div style="display: inline">
              <input
                type="text"
                placeholder="Search By Seller"
                id="searchSeller"
                style="
                  background: none;
                  border: none;
                  outline: none;
                  border-bottom: 2px solid grey;
                  padding: 12px;
                "
                oninput="searchByColumn(2, 'searchSeller');"
              />
              <span class="fa-solid fa-magnifying-glass iconmag"></span>
            </div>
          </div> -->

      <!-- Search by Year -->
      <!-- <div style="margin-right: 20px">
            <div style="display: inline">
              <input
                type="text"
                placeholder="Search By Year"
                id="searchYear"
                style="
                  background: none;
                  border: none;
                  outline: none;
                  border-bottom: 2px solid grey;
                  padding: 12px;
                "
                oninput="searchByColumn(3, 'searchYear');"
              />
              <span class="fa-solid fa-magnifying-glass iconmag"></span>
            </div>
          </div> -->

      <!-- Search by Price -->
      <!-- <div style="margin-right: 20px">
            <div style="display: inline">
              <input
                type="text"
                placeholder="Search By Price"
                id="searchPrice"
                style="
                  background: none;
                  border: none;
                  outline: none;
                  border-bottom: 2px solid grey;
                  padding: 12px;
                "
                oninput="searchByColumn(4, 'searchPrice');"
              />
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
            <label for="">Enter Name</label>
            <input
              type="text"
              name=""
              id="searchBrand"
              placeholder="Search By Brand"
              oninput="searchByColumn(1, 'searchBrand');"
            />
          </div>
        </div>
        <div class="col-lg-2">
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
  <script src="js/enquiry.js"></script>
  <script src="js/adminscript.js"></script>
</html>
