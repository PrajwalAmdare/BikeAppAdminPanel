<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
  <head>
    <meta charset="ISO-8859-1" />
    <title>Insert title here</title>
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
  </head>

  <body>
    <jsp:include page="sidenav.jsp"></jsp:include>
    <section id="content">
      <jsp:include page="header.jsp"></jsp:include>

      <main id="main" class="main">
        <div class="pagetitle">
          <h1>Registered Sellers</h1>
          <nav>
            <ol class="breadcrumb">
              <li class="breadcrumb-item">
                <a href="/">
                  <i class="fa-solid fa-shop"></i>
                </a>
              </li>
              <li class="breadcrumb-item action">Registered Sellers</li>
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
              <input type="text" name="" id="" placeholder="Search" />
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
                        <th>Full Name</th>
                        <th>Date of Birth</th>
                        <th>Email Id</th>
                        <th>Mobile No</th>
                        <th>Location</th>
                        <th>Action</th>
                      </tr>
                    </thead>
                    <tbody class="tablebody">
                      <tr>
                        <td>1</td>
                        <td>PMN</td>
                        <td>25/10/2000</td>
                        <td>abc@gmail.com</td>
                        <td>7654930120</td>
                        <td>Nagpur</td>
                        <td>
                          <!-- <a><i class="fa-regular fa-pen-to-square"
											style="color: #12e068; padding-right: 10px; margin-top: 20px; font-size: 18px"></i></a> -->
                          <a
                            ><i
                              class="fa-solid fa-trash"
                              style="
                                color: #eb070f;
                                margin-top: 20px;
                                font-size: 18px;
                              "
                            ></i
                          ></a>
                        </td>
                      </tr>
                    </tbody>
                  </table>
                </div>
              </div>
            </div>
          </div>
        </div>
      </main>
    </section>
    <script src="js/adminscript.js"></script>
  </body>
</html>
