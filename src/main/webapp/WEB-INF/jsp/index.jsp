<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
  <head>
    <meta charset="ISO-8859-1" />
    <title>Insert title here</title>
    <link rel="stylesheet" type="text/css" href="css/admin.css" />
    <script
      src="https://kit.fontawesome.com/ae73087723.js"
      crossorigin="anonymous"
    ></script>
    <link
      href="https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css"
      rel="stylesheet"
    />
    <script src="https://cdn.jsdelivr.net/npm/apexcharts"></script>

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
  </head>
  <style>
    @charset "ISO-8859-1";

    @import url("https://fonts.googleapis.com/css2?family=Poppins:wght@200;300;400;500;600;700;800;900&display=swap");

    * {
      padding: 0;
      margin: 0;
      box-sizing: border-box;
    }

    a {
      text-decoration: none;
    }

    li {
      list-style: none;
    }

    body {
      /* background-color: rgb(244, 244, 244); */
      font-family: "Poppins", sans-serif;
    }

    .container1 {
      width: 100%;
      height: 100%;
      background-color: #f5f4f2;
    }

    .cont2 {
      display: grid;
      grid-template-columns: 1fr 1fr 1fr 1fr;
      grid-gap: 30px;
      background-color: white;
      padding: 10px;
      border-radius: 7px;
      box-shadow: 5px 2px 10px #ccd9d9;
    }

    .TableContainer {
      margin-top: 20px;
      background: #fff;
      border-radius: 7px;
      border: 1.5px solid #e8e8e8;
      padding: 20px;
      cursor: pointer;
      overflow: scroll;
    }

    .MainTable {
      border-collapse: collapse;
      text-align: center;
      overflow: auto;
      cursor: pointer;
      width: 100%;
    }

    .image-gallery {
      display: flex;
      flex-wrap: wrap;
    }

    .big-image {
    }

    .thumbnail {
      width: 100px;
      margin: 5px;
      cursor: pointer;
    }

    .thumbnail img {
      width: 100%;
      border: 3px solid transparent;
    }

    .thumbnail.selected img {
      border-color: #0274be;
      /* Change border color as needed */
    }

    @media screen and (max-width: 1000px) {
      .container2 {
        grid-template-columns: 100%;
      }
    }

    .TableContainer::-webkit-scrollbar {
      width: 20px;
    }

    .TableContainer::-webkit-scrollbar-track {
      background: #f1f1f1;
    }

    .TableContainer::-webkit-scrollbar-thumb {
      background: #888;
    }

    .TableContainer::-webkit-scrollbar-thumb:hover {
      background: #555;
    }

    .tableheading th {
      padding: 1rem;
      text-transform: capitalize;
      letter-spacing: 0.1rem;
      font-size: 0.9rem;
      font-weight: 600;
      color: black;
      background-color: #0274be;
    }

    .tablebody {
      padding: 1rem 1.8rem;
      font-weight: 500;
      font-size: 13.5px;
    }

    .cards:active {
      border: 3px solid #0274be;
    }

    @media screen and (max-width: 1000px) {
      .cont2 {
        grid-template-columns: 1fr;
      }
    }
  </style>
  <body>
    <jsp:include page="sidenav.jsp"></jsp:include>
    <jsp:include page="header.jsp"></jsp:include>
    <main id="main" class="main">
      <div class="pagetitle">
        <h1>Dashboard</h1>
        <nav>
          <ol class="breadcrumb">
            <li class="breadcrumb-item">
              <a href="/">
                <i class="bi bi-house-door"></i>
              </a>
            </li>
            <li class="breadcrumb-item action">Dashboard</li>
          </ol>
        </nav>
      </div>

      <div class="dashboard">
        <div class="row">
          <div class="col-lg-8">
            <div class="row">
              <div class="col-xxl-4 col-md-4">
                <div class="card info-card sales-card">
                  <div class="filter dropdown-center">
                    <a href="#" class="icon" data-bs-toggle="dropdown">
                      <i class="bi bi-three-dots"></i>
                    </a>
                    <ul class="dropdown-menu">
                      <li class="dropdown-header text-start">
                        <h6>Filter</h6>
                      </li>
                      <li>
                        <a href="#" class="dropdown-item"> Today </a>
                      </li>
                      <li>
                        <a href="#" class="dropdown-item"> This Month </a>
                      </li>
                      <li>
                        <a href="#" class="dropdown-item"> This Year </a>
                      </li>
                    </ul>
                  </div>
                  <div class="card-body">
                    <h5 class="card-title">Revenue <span>| Today</span></h5>

                    <div class="d-flex align-items-center" style="gap: 0.6rem">
                      <div
                        class="card-icon rounded-circle d-flex align-items-center justify-content-center"
                      >
                        <i class="bi bi-currency-dollar"></i>
                      </div>

                      <div class="ps-3">
                        <h6>3246</h6>
                        <span
                          class="text-danger small pt-1"
                          style="font-weight: 700"
                          >8%</span
                        >
                        <span class="text-muted small pt-2 ps-1">decrease</span>
                      </div>
                    </div>
                  </div>
                </div>
              </div>
              <div class="col-xxl-4 col-md-4">
                <div class="card info-card sales-card">
                  <div class="filter dropdown-center">
                    <a href="#" class="icon" data-bs-toggle="dropdown">
                      <i class="bi bi-three-dots"></i>
                    </a>
                    <ul class="dropdown-menu">
                      <li class="dropdown-header text-start">
                        <h6>Filter</h6>
                      </li>
                      <li>
                        <a href="#" class="dropdown-item"> Today </a>
                      </li>
                      <li>
                        <a href="#" class="dropdown-item"> This Month </a>
                      </li>
                      <li>
                        <a href="#" class="dropdown-item"> This Year </a>
                      </li>
                    </ul>
                  </div>
                  <div class="card-body">
                    <h5 class="card-title">Sales <span>| Today</span></h5>

                    <div class="d-flex align-items-center" style="gap: 0.6rem">
                      <div
                        class="card-icon rounded-circle d-flex align-items-center justify-content-center"
                      >
                        <i class="bi bi-cart"></i>
                      </div>

                      <div class="ps-3">
                        <h6>145</h6>
                        <span
                          class="text-success small pt-1"
                          style="font-weight: 700"
                          >12%</span
                        >
                        <span class="text-muted small pt-2 ps-1">increase</span>
                      </div>
                    </div>
                  </div>
                </div>
              </div>
              <div class="col-xxl-4 col-md-4">
                <div class="card info-card sales-card">
                  <div class="filter dropdown-center">
                    <a href="#" class="icon" data-bs-toggle="dropdown">
                      <i class="bi bi-three-dots"></i>
                    </a>
                    <ul class="dropdown-menu">
                      <li class="dropdown-header text-start">
                        <h6>Filter</h6>
                      </li>
                      <li>
                        <a href="#" class="dropdown-item"> Today </a>
                      </li>
                      <li>
                        <a href="#" class="dropdown-item"> This Month </a>
                      </li>
                      <li>
                        <a href="#" class="dropdown-item"> This Year </a>
                      </li>
                    </ul>
                  </div>
                  <div class="card-body">
                    <h5 class="card-title">Expense <span>| Today</span></h5>

                    <div class="d-flex align-items-center" style="gap: 0.6rem">
                      <div
                        class="card-icon rounded-circle d-flex align-items-center justify-content-center"
                      >
                        <i class="bi bi-cart"></i>
                      </div>

                      <div class="ps-3">
                        <h6>145</h6>
                        <span
                          class="text-success small pt-1"
                          style="font-weight: 700"
                          >12%</span
                        >
                        <span class="text-muted small pt-2 ps-1">increase</span>
                      </div>
                    </div>
                  </div>
                </div>
              </div>

              <div class="col-12">
                <div class="card reportChart">
                  <div class="filter dropdown-center">
                    <a href="#" class="icon" data-bs-toggle="dropdown">
                      <i class="bi bi-three-dots"></i>
                    </a>
                    <ul class="dropdown-menu">
                      <li class="dropdown-header text-start">
                        <h6>Filter</h6>
                      </li>
                      <li>
                        <a href="#" class="dropdown-item"> Today </a>
                      </li>
                      <li>
                        <a href="#" class="dropdown-item"> This Month </a>
                      </li>
                      <li>
                        <a href="#" class="dropdown-item"> This Year </a>
                      </li>
                    </ul>
                  </div>
                  <div class="card-body">
                    <h5 class="card-title">Reports <span>/Today</span></h5>
                    <div
                      id="chart"
                      style="font-family: 'Nunito', sans-serif"
                    ></div>
                  </div>
                </div>
              </div>

              <div class="col-12">
                <div class="card recent-sales overflow-auto">
                  <div class="filter dropdown-center">
                    <a href="#" class="icon" data-bs-toggle="dropdown">
                      <i class="bi bi-three-dots"></i>
                    </a>
                    <ul class="dropdown-menu">
                      <li class="dropdown-header text-start">
                        <h6>Filter</h6>
                      </li>
                      <li>
                        <a href="#" class="dropdown-item"> Today </a>
                      </li>
                      <li>
                        <a href="#" class="dropdown-item"> This Month </a>
                      </li>
                      <li>
                        <a href="#" class="dropdown-item"> This Year </a>
                      </li>
                    </ul>
                  </div>

                  <div class="card-body">
                    <h5 class="card-title">
                      Recent Sales <span>| Today</span>
                    </h5>

                    <table class="table table-borderless datatable">
                      <thead class="table-light">
                        <tr>
                          <th scope="col">#</th>
                          <th scope="col">Customer</th>
                          <th scope="col">Product</th>
                          <th scope="col">Price</th>
                          <th scope="col">Status</th>
                        </tr>
                      </thead>
                      <tbody>
                        <tr>
                          <th scope="row">
                            <a href="#">1</a>
                          </th>
                          <td>Arun Kumar</td>
                          <td>
                            <a href="#" className="text-primary">Milk</a>
                          </td>
                          <td>$29</td>
                          <td>
                            <span class="badge bg-success text-white"
                              >Approved</span
                            >
                          </td>
                        </tr>

                        <tr>
                          <th scope="row">
                            <a href="#">2</a>
                          </th>
                          <td>Deepak Dalwe</td>
                          <td>
                            <a href="#" className="text-primary">Ghee</a>
                          </td>
                          <td>$16.5</td>
                          <td>
                            <span class="badge bg-danger text-white"
                              >Rejected</span
                            >
                          </td>
                        </tr>
                        <tr>
                          <th scope="row">
                            <a href="#">2</a>
                          </th>
                          <td>Deepak Dalwe</td>
                          <td>
                            <a href="#" className="text-primary">Ghee</a>
                          </td>
                          <td>$16.5</td>
                          <td>
                            <span class="badge bg-danger text-white"
                              >Rejected</span
                            >
                          </td>
                        </tr>
                        <tr>
                          <th scope="row">
                            <a href="#">2</a>
                          </th>
                          <td>Deepak Dalwe</td>
                          <td>
                            <a href="#" className="text-primary">Ghee</a>
                          </td>
                          <td>$16.5</td>
                          <td>
                            <span class="badge bg-danger text-white"
                              >Rejected</span
                            >
                          </td>
                        </tr>
                      </tbody>
                    </table>
                  </div>
                </div>
              </div>
            </div>
          </div>
          <div class="col-lg-4">
            <div class="card">
              <div class="filter dropdown-center">
                <a href="#" class="icon" data-bs-toggle="dropdown">
                  <i class="bi bi-three-dots"></i>
                </a>
                <ul class="dropdown-menu">
                  <li class="dropdown-header text-start">
                    <h6>Filter</h6>
                  </li>
                  <li>
                    <a href="#" class="dropdown-item"> Today </a>
                  </li>
                  <li>
                    <a href="#" class="dropdown-item"> This Month </a>
                  </li>
                  <li>
                    <a href="#" class="dropdown-item"> This Year </a>
                  </li>
                </ul>
              </div>

              <div class="card-body">
                <h5 class="card-title">Recent Activity <span>| Today</span></h5>
                <div class="activity">
                  <div class="activity-item d-flex">
                    <div class="activite-label">32 min</div>
                    <i
                      class="bi bi-circle-fill activity-badge text-success align-self-start"
                    ></i>
                    <div class="activity-content">
                      ascascascasckl las
                      <a href="#" class="fw-bold text-dark">as as jkasnk</a>
                    </div>
                  </div>
                  <div class="activity-item d-flex">
                    <div class="activite-label">45 min</div>
                    <i
                      class="bi bi-circle-fill activity-badge text-warning align-self-start"
                    ></i>
                    <div class="activity-content">
                      ascascascasckl lkmaxklas
                      <a href="#" class="fw-bold text-dark">as as jka</a>
                    </div>
                  </div>
                  <div class="activity-item d-flex">
                    <div class="activite-label">1 hr</div>
                    <i
                      class="bi bi-circle-fill activity-badge text-danger align-self-start"
                    ></i>
                    <div class="activity-content">
                      ascascascasckl lkmaxklas
                      <a href="#" class="fw-bold text-dark">as as jka</a>
                    </div>
                  </div>
                  <div class="activity-item d-flex">
                    <div class="activite-label">2 hr</div>
                    <i
                      class="bi bi-circle-fill activity-badge text-info align-self-start"
                    ></i>
                    <div class="activity-content">
                      ascascascasckl lkmaxklas
                      <a href="#" class="fw-bold text-dark">as as jka</a>
                    </div>
                  </div>
                  <div class="activity-item d-flex">
                    <div class="activite-label">3 hr</div>
                    <i
                      class="bi bi-circle-fill activity-badge text-dark align-self-start"
                    ></i>
                    <div class="activity-content">
                      ascascascasckl lkmaxklas
                      <a href="#" class="fw-bold text-dark">as as jka</a>
                    </div>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
    </main>
    <script src="js/chartScript.js"></script>
    <script src="js/adminscript.js"></script>
  </body>
</html>
