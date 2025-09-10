<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css" rel="stylesheet"
        integrity="sha384-rbsA2VBKQhggwzxH7pPCaAqO46MgnOM80zW1RWuH61DGLwZJEdK2Kadq2F9CUG65" crossorigin="anonymous">
    <link rel="stylesheet" href="./style.css">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css" rel="stylesheet">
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
                <form oninput="calculateEMI()">
                    <div class="row mt-4">
                        <div class="col-lg-12 col-sm-12 col-12 mb-5">
                            <input id="sellAmount" class="form-control" type="number" placeholder="Total Amount" />
                        </div>
                        <div class="col-lg-12 col-sm-12 col-12 mb-5">
                            <input id="downPayment" class="form-control" type="number" placeholder="Down Payment" />
                        </div>

                        <div class="col-lg-12 col-sm-12 col-12 mb-3 mt-2">
                            <label class="mb-1">Interest Rate (%)</label>
                            <input type="range" class="form-range" id="interestRate" min="1" max="20" value="10" />
                            <p id="interestRateDisplay" class="text-center mt-3" style="font-size: 24px; font-weight: 600; color: #0d6efd;">10%</p>
                        </div>

                        <div class="col-lg-12 col-sm-12 col-12 mb-3 mt-2">
                            <label class="mb-1">Loan Tenure (in months)</label>
                            <input type="range" class="form-range" id="tenure" min="6" max="60" value="12" />
                            <p id="tenureDisplay" class="text-center mt-3" style="font-size: 24px; font-weight: 600; color: #0d6efd;">12 Months</p>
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
                    <p id="emiResult" class="text-center" style="font-weight: 700; font-size: 40px; color: #0d6efd;">&#x20B9; 0 / month</p>
                </div>
            </div>
        </div>
    </div>

    <jsp:include page="applicationFooter.jsp"></jsp:include>

    <script>
        const sellAmount = document.getElementById("sellAmount");
        const downPayment = document.getElementById("downPayment");
        const interestRate = document.getElementById("interestRate");
        const tenure = document.getElementById("tenure");
        const interestRateDisplay = document.getElementById("interestRateDisplay");
        const tenureDisplay = document.getElementById("tenureDisplay");
        const emiResult = document.getElementById("emiResult");

        function calculateEMI() {
            const P = parseFloat(sellAmount.value || 0) - parseFloat(downPayment.value || 0);
            const annualRate = parseFloat(interestRate.value);
            const N = parseInt(tenure.value);

            interestRateDisplay.textContent = annualRate + "%";
            tenureDisplay.textContent = N + " Months";

            if (P <= 0 || isNaN(P)) {
                emiResult.innerHTML = "₹ 0 / month";
                return;
            }

            const R = annualRate / 12 / 100; // Monthly interest rate

            const EMI = (P * R * Math.pow(1 + R, N)) / (Math.pow(1 + R, N) - 1);

            if (isFinite(EMI)) {
                emiResult.innerHTML = "₹ " + Math.round(EMI).toLocaleString() + " / month";
            } else {
                emiResult.innerHTML = "₹ 0 / month";
            }
        }


        window.addEventListener("DOMContentLoaded", calculateEMI);
    </script>
    <script src="js/adminscript.js"></script>
</body>

</html>
