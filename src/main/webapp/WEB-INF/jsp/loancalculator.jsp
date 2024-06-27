<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1" />
<title>Loan Calculator</title>
<link rel="stylesheet" href="css/admin.css" />
<script src="https://kit.fontawesome.com/ae73087723.js"
    crossorigin="anonymous"></script>
<link href="https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css"
    rel="stylesheet" />
<script
    src="https://cdnjs.cloudflare.com/ajax/libs/apexcharts/3.46.0/apexcharts.min.js"></script>
<link rel="stylesheet"
    href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css" />
<script
    src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.11.8/dist/umd/popper.min.js"
    integrity="sha384-I7E8VVD/ismYTF4hNIPjVp/Zjvgyol6VFvRkX/vR+Vc4jQkC+hVqc2pM8ODewa9r"
    crossorigin="anonymous"></script>
<script
    src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.min.js"
    integrity="sha384-0pUGZvbkm6XF6gxjEnlmuGrJXVbNuzT9qBBavbLwCsOGabYfZo0T0to5eqruptLy"
    crossorigin="anonymous"></script>

<script
    src="https://ajax.googleapis.com/ajax/libs/jquery/3.5.1/jquery.min.js"></script>
</head>

<body>
    <jsp:include page="sidenav.jsp"></jsp:include>
    <jsp:include page="header.jsp"></jsp:include>
    <main id="main" class="main">
        <div class="container1">
            <h1
                style="padding-top: 50px; margin-bottom: 30px; text-align: center; font-weight: 600; font-size: 30px;">
                Loan Calculator with Down Payment</h1>
            <form id="emiForm">
                <div class="row" id="emiContainer">
                    <div class="col-lg-3">
                        <div class="d-flex flex-column formFields">
                            <label for="principal">Enter Bike Price (&#8377;)</label> <input
                                type="number" name="principal" id="principal"
                                placeholder="Eg. 250000" required="required" />
                        </div>
                    </div>
                    <div class="col-lg-3">
                        <div class="d-flex flex-column formFields">
                            <label for="downPayment">Enter Down Payment (&#8377;)</label> <input
                                type="number" name="downPayment" id="downPayment"
                                placeholder="Eg. 20000" required="required" />
                        </div>
                    </div>
                    <div class="col-lg-3">
                        <div class="d-flex flex-column formFields">
                            <label for="termMonths">Enter Loan Term (In Months)</label> <input
                                type="number" name="termMonths" id="termMonths"
                                placeholder="Eg. 5" required="required" />
                        </div>
                    </div>
                    <div class="col-lg-3">
                        <div class="d-flex flex-column formFields">
                            <label for="annualRate">Enter Interest Rate PA(%)</label> <input
                                type="number" name="annualRate" id="annualRate"
                                placeholder="Eg. 10" required="required" />
                        </div>
                    </div>
                </div>

                <div class="row">
                    <div class="col-12 text-center">
                        <button id="saveBtn" type="button" class="btnStyle bg-primary">Calculate EMI</button>
                    </div>
                </div>
            </form>
        </div>
        <div id="results" class="row p-2 py-3 mt-4 bg-white shadow-sm"
            style="display: flex; justify-content: space-between; font-family: 'Poppins', sans-serif; border-radius: 5px;">
            <!-- Display Result -->

            <div style="margin-left: 30px;">
                <div style="margin-top: 30px; margin-bottom: 30px;">
                    <p id="emi" class="m-0" style="font-weight: 500; font-size: 15px;"></p>
                </div>

                <div style="margin-top: 30px; margin-bottom: 30px;">
                    <p id="taxableAmount" class="m-0"
                        style="font-weight: 500; font-size: 15px;"></p>
                </div>
            </div>

            <div style="margin-right: 30px;">
                <div style="margin-top: 30px; margin-bottom: 30px;">
                    <p id="finalAmount" class="m-0"
                        style="font-weight: 500; font-size: 15px;"></p>
                </div>

                <div style="margin-top: 30px; margin-bottom: 30px;">
                    <p id="extraAmount" class="m-0"
                        style="font-weight: 500; font-size: 15px;"></p>
                </div>
            </div>
        </div>
    </main>

    <script>
        $(document).ready(function() {
            $('#saveBtn').on('click', function() {
                var principal = parseFloat($('#principal').val());
                var annualRate = parseFloat($('#annualRate').val());
                var termMonths = parseInt($('#termMonths').val());
                var downPayment = parseFloat($('#downPayment').val());

                var data = {
                    principal: principal,
                    annualRate: annualRate,
                    termMonths: termMonths,
                    downPayment: downPayment
                };

                $.ajax({
                    url: 'computeFlateEMI',
                    type: 'POST',
                    contentType: 'application/json',
                    data: JSON.stringify(data),
                    success: function(response) {
                        $('#emi').text('Monthly EMI: \u20B9 ' + response.emi.toFixed(2));
                        $('#taxableAmount').text('Taxable Amount: \u20B9 ' + response.taxableAmount.toFixed(2));
                        $('#finalAmount').text('Total Amount To Be Paid: \u20B9 ' + response.finalAmount.toFixed(2));
                        $('#extraAmount').text('Interest Amount: \u20B9' + response.totalInterest.toFixed(2));
                    },
                    error: function(error) {
                        alert('Invalid EMI calculation. Check inputs.');
                    }
                });
            });
        });
    </script>
</body>
</html>
