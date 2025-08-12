<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <title>Profile</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f6f7fa;
            margin: 0;
        }
        .container {
            max-width: 430px;
            margin: 66px auto;
            background: #fff;
            border-radius: 16px;
            box-shadow: 0 6px 24px rgba(0,0,0,0.09);
            padding: 40px 36px 32px 36px;
            box-sizing: border-box;
        }
        h2 {
            text-align: left;
            color: #1d2036;
            letter-spacing: 0.5px;
            font-size: 2.1rem;
            font-weight: 700;
            margin: 0 0 34px 0;
        }
        .form-group {
            margin-bottom: 14px;
            display: flex;
            flex-direction: column;
        }
        label {
            font-weight: 600;
            color: #444e5e;
            margin-bottom: 7px;
            font-size: 1.06rem;
        }
        input[type="text"][readonly] {
            padding: 13px 15px;
            border: 2px solid #ececec;
            border-radius: 7px;
            font-size: 1.13rem;
            color: #888;
            outline: none;
            background: #f1f3f6;
            cursor: not-allowed;
        }
        .readonly-note {
            font-size: 0.97rem;
            color: #666;
            margin-top: 6px;
            min-height: 18px;
        }
    </style>
    <script>
        window.onload = function() {
            const mobileInput = document.getElementById("mobileNumber");
            const savedMobile = localStorage.getItem('currentMobileNumber');
            if (savedMobile) mobileInput.value = savedMobile;
            else mobileInput.value = "Not Available";
        };
    </script>
</head>
<body>
   <jsp:include page="applicationHeader.jsp"></jsp:include>

    <div class="container">
        <h2>Your Profile</h2>
        <form id="profileForm" autocomplete="off">
            <div class="form-group">
                <label for="mobileNumber">Mobile Number</label>
                <input 
                    type="text" 
                    id="mobileNumber" 
                    name="mobileNumber" 
                    placeholder="Mobile number will appear here"
                    maxlength="15"
                    readonly
                />
                <div class="readonly-note">This is your registered mobile number.</div>
            </div>
        </form>
    </div>
</body>
</html>
