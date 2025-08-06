<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css" rel="stylesheet"
        integrity="sha384-rbsA2VBKQhggwzxH7pPCaAqO46MgnOM80zW1RWuH61DGLwZJEdK2Kadq2F9CUG65" crossorigin="anonymous">
    <link rel="stylesheet" href="css/style.css">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css" rel="stylesheet">

    <!-- flat flatpickr -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/flatpickr/dist/flatpickr.min.css">
    <script src="https://cdn.jsdelivr.net/npm/flatpickr"></script>

    <title>Right Choice Bike Bazar</title>
    <style>

    </style>
</head>

<body>

   <jsp:include page="applicationHeader.jsp"></jsp:include>

    <!-- Buy Bike -->
    <div class="container-fluid mt-lg-5" id="butbike">
        <div class="row" id="home">
            <div class="col-lg-4 p-0 d-none d-lg-block">
                <img src="./assets/buyBike.jpg" alt="logo" style="width: 100%; height: 100%;" />
            </div>
            <div class="col-lg-8 col-sm-12 col-12">
                <div class="pt-sm-5 pt-lg-0 pt-5">
                    <h1 class="text-center text-lg-start mt-5">Add Bike</h1>
                </div>
                <form action="">
                    <div class="row mt-4">
                        <div class="col-lg-4 col-sm-12 col-12 mb-3">
                            <select class="form-select" aria-label="Default select example">
                                <option selected>Select Fuel</option>
                                <option value="1">One</option>
                                <option value="2">Two</option>
                                <option value="3">Three</option>
                            </select>
                        </div>
                        <div class="col-lg-4 col-sm-12 col-12 mb-3">
                            <select class="form-select" aria-label="Default select example">
                                <option selected>Select Brand</option>
                                <option value="1">One</option>
                                <option value="2">Two</option>
                                <option value="3">Three</option>
                            </select>
                        </div>
                        <div class="col-lg-4 col-sm-12 col-12 mb-3">
                            <select class="form-select" aria-label="Default select example">
                                <option selected>Select Model</option>
                                <option value="1">One</option>
                                <option value="2">Two</option>
                                <option value="3">Three</option>
                            </select>
                        </div>
                        <div class="col-lg-4 col-sm-12 col-12 mb-3">
                            <select class="form-select" aria-label="Default select example">
                                <option selected>Select Variant</option>
                                <option value="1">One</option>
                                <option value="2">Two</option>
                                <option value="3">Three</option>
                            </select>
                        </div>
                        <div class="col-lg-4 col-sm-12 col-12 mb-3">
                            <input id="yearPicker" class="form-control" placeholder="Select Year of Purchase" />
                        </div>
                        <div class="col-lg-4 col-sm-12 col-12 mb-3">
                            <select class="form-select" aria-label="Default select example">
                                <option selected>Select Ownership</option>
                                <option value="1">One</option>
                                <option value="2">Two</option>
                                <option value="3">Three</option>
                            </select>
                        </div>
                        <div class="col-lg-4 col-sm-12 col-12 mb-3">
                            <input type="text" class="form-control" placeholder="Enter Vehicle No"
                                aria-label="Bike Model" />
                        </div>
                        <div class="col-lg-4 col-sm-12 col-12 mb-3">
                            <input type="text" class="form-control" placeholder="Enter Location"
                                aria-label="Bike Model" />
                        </div>
                        <div class="col-lg-4 col-sm-12 col-12 mb-3">
                            <input type="text" class="form-control" placeholder="Enter Price" aria-label="Bike Model" />
                        </div>
                        <div class="col-lg-4 col-sm-12 col-12 mb-3">
                            <input type="text" class="form-control" placeholder="Enter Driven Kilometers"
                                aria-label="Bike Model" />
                        </div>
                        <div class="col-lg-4 col-sm-12 col-12 mb-3">
                            <select class="form-select" aria-label="Default select example">
                                <option selected>Insurance Validation</option>
                                <option value="1">One</option>
                                <option value="2">Two</option>
                                <option value="3">Three</option>
                            </select>
                        </div>
                        <div class="col-lg-4 col-sm-12 col-12 mb-3">
                            <input type="text" class="form-control" placeholder="Enter RTO" aria-label="Bike Model" />
                        </div>
                        <div class="col-lg-4 col-sm-12 col-12 mb-3">
                            <select class="form-select" aria-label="Default select example">
                                <option selected>Select City</option>
                                <option value="1">One</option>
                                <option value="2">Two</option>
                                <option value="3">Three</option>
                            </select>
                        </div>

                    </div>
                    <div class="row">
                        <div class="col-lg-3 col-sm-12 col-12 mb-3">
                            <input type="file" class="form-control" aria-label="Bike Model" />
                        </div>
                        <div class="col-lg-3 col-sm-12 col-12 mb-3">
                            <input type="file" class="form-control" aria-label="Bike Model" />
                        </div>
                        <div class="col-lg-3 col-sm-12 col-12 mb-3">
                            <input type="file" class="form-control" aria-label="Bike Model" />
                        </div>
                        <div class="col-lg-3 col-sm-12 col-12 mb-3">
                            <input type="file" class="form-control" aria-label="Bike Model" />
                        </div>
                    </div>

                    <div class="row">
                        <div class="col-lg-12 col-sm-12 col-12 mb-3 text-center mt-3">
                            <button class="btn btn-success ">Save</button>
                        </div>
                    </div>
                </form>
            </div>
        </div>
    </div>
    
    <jsp:include page="applicationFooter.jsp"></jsp:include>



   



    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.bundle.min.js"
        integrity="sha384-kenU1KFdBIe4zVF0s0G1M5b4hcpxyD9F7jL+jjXkk+Q2h455rYXK/7HAuoJl+0I4" crossorigin="anonymous">
        </script>
    <script src="js/script.js"></script>
</body>

</html>