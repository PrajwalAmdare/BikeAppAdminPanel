<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <title>Profile </title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f7f9fc;
            margin: 0;
            padding: 0;
        }

        .container {
            max-width: 500px;
            margin: 60px auto;
            background: #fff;
            border-radius: 8px;
            box-shadow: 0 0 15px rgba(0,0,0,0.1);
            padding: 30px 40px;
        }

        h2 {
            text-align: center;
            color: #333;
            margin-bottom: 30px;
        }

        label {
            display: block;
            font-weight: 600;
            margin-bottom: 8px;
            color: #555;
        }

        input[type="text"] {
            width: 100%;
            padding: 12px 15px;
            font-size: 16px;
            border: 1.8px solid #ccc;
            border-radius: 5px;
            box-sizing: border-box;
            transition: border-color 0.3s ease;
        }

        input[type="text"]:focus {
            outline: none;
            border-color: #007BFF;
        }

        .button-group {
            display: flex;
            justify-content: space-between;
            margin-top: 30px;
        }

        button {
            font-size: 16px;
            padding: 12px 25px;
            border-radius: 5px;
            cursor: pointer;
            border: none;
            transition: background-color 0.3s ease;
            user-select: none;
        }

        #editBtn {
            background-color: #ffc107;
            color: #fff;
        }
        #editBtn:hover {
            background-color: #e0a800;
        }

        #saveBtn {
            background-color: #28a745;
            color: #fff;
        }
        #saveBtn:hover {
            background-color: #218838;
        }

        /* Disable input when not editing */
        input[readonly] {
            background-color: #e9ecef;
            cursor: not-allowed;
        }
    </style>

    <script>
        window.onload = function() {
            const mobileInput = document.getElementById("mobileNumber");
            const editBtn = document.getElementById("editBtn");
            const saveBtn = document.getElementById("saveBtn");

            // Initially, mobile input is readonly
            mobileInput.readOnly = true;
            saveBtn.disabled = true;

            editBtn.addEventListener('click', function() {
                mobileInput.readOnly = false;
                mobileInput.focus();
                saveBtn.disabled = false;
                editBtn.disabled = true;
            });

            saveBtn.addEventListener('click', function() {
                // Basic validation for mobile number (simple digits only check)
                let mobileVal = mobileInput.value.trim();
                const mobilePattern = /^[0-9]{10,15}$/; // Allow 10 to 15 digits

                if (!mobilePattern.test(mobileVal)) {
                    alert("Please enter a valid mobile number (10 to 15 digits).");
                    mobileInput.focus();
                    return;
                }

                mobileInput.readOnly = true;
                saveBtn.disabled = true;
                editBtn.disabled = false;

                // Here you can add further logic to submit the mobile number to the server if needed.
                alert("Mobile number saved: " + mobileVal);
            });
        };
    </script>
</head>
<body>

	   <jsp:include page="applicationHeader.jsp"></jsp:include>

    <div class="container">
        <h2>Profile Application</h2>
        <form id="profileForm" method="post" action="saveProfile"> 
            <!-- action can be modified to your server endpoint -->

            <label for="mobileNumber">Mobile Number</label>
            <input 
                type="text" 
                id="mobileNumber" 
                name="mobileNumber" 
                placeholder="Enter your mobile number"
                maxlength="15"
                autocomplete="off"
                />

            <div class="button-group">
                <button type="button" id="editBtn">Edit</button>
                <button type="button" id="saveBtn">Save</button>
            </div>
        </form>
    </div>
</body>
</html>