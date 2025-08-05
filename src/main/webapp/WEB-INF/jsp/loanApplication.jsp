<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css" rel="stylesheet"
        integrity="sha384-rbsA2VBKQhggwzxH7pPCaAqO46MgnOM80zW1RWuH61DGLwZJEdK2Kadq2F9CUG65" crossorigin="anonymous">
    <link rel="stylesheet" href="./style.css">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css" rel="stylesheet">

    <!-- flat flatpickr -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/flatpickr/dist/flatpickr.min.css">
    <script src="https://cdn.jsdelivr.net/npm/flatpickr"></script>

    <title>Right Choice Bike Bazar</title>
</head>

<body>
     <jsp:include page="applicationHeader.jsp"></jsp:include>
   
    <div class="container" id="butbike" style="margin-top: 80px;">
        <div class="py-4">
            <h1 class="text-center">EMI Calculator</h1>
        </div>
        <div class="row">
            <div class="col-lg-6 col-sm-12 col-12">
                <form action="">
                    <div class="row mt-4">
                        <div class="col-lg-12 col-sm-12 col-12 mb-5">
                            <input id="yearPicker" class="form-control" placeholder="Total Sell Amount" />
                        </div>
                        <div class="col-lg-12 col-sm-12 col-12 mb-5">
                            <input id="yearPicker" class="form-control" placeholder="Down Payment" />
                        </div>
                        <div class="col-lg-12 col-sm-12 col-12 mb-3 mt-2">
                            <label class="mb-1">Interest Rate</label>
                            <div class="" style="gap: 1rem;">
                                <input type="range" class="form-range" min="0" max="100" value="50" />
                                <p id="display1" class="text-center mt-3" style="font-size: 30px; font-weight: 600; color: #0d6efd;">16 %</p>
                            </div>
                        </div>

                        <div class="col-lg-12 col-sm-12 col-12 mb-3 mt-2">
                            <label class="mb-1">Loan Tenure</label>
                            <div class="" style="gap: 1rem;">
                                <input type="range" class="form-range" min="0" max="100" value="50" />
                                <p id="display1" class="text-center mt-3" style="font-size: 30px; font-weight: 600; color: #0d6efd;">6 Months</p>
                            </div>
                        </div>
                    </div>
                </form>
            </div>
            <div class="col-lg-1 justify-content-center d-none d-lg-flex align-items-center">
                <div style="width: 1.5px; height: 100%; background-color: #e9e9e9;"></div>
            </div>
            <div class="col-lg-5 col-sm-12 col-12">
                <div class="mt-2">
                    <p style="font-size: 30px; text-align: center;">Your Loan EMI is</p>
                    <p class="text-center" style="font-weight: 700; font-size: 40px; color: #0d6efd;">&#x20B9; 32,000 / month</p>
                </div>
            </div>


<jsp:include page="applicationFooter.jsp"></jsp:include>

        </div>
        <script src="./script.js"></script>
</body>

</html>