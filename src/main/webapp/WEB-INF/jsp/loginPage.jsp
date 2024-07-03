<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <script src="https://kit.fontawesome.com/ae73087723.js" crossorigin="anonymous"></script>
    <title>Login Page</title>
</head>
<style>
    @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@200;300;400;500;600;700;800;900&display=swap');
    @import url('https://fonts.googleapis.com/css2?family=Alegreya:ital,wght@0,400..900;1,400..900&display=swap');

    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
    }

    body {
        font-family: 'Nunito', sans-serif;
    }

    .container {
        width: 100%;
        height: 100vh;
        background-image: url(uploads/bikelogo3.jpg);
        background-position: center;
        background-size: cover;
        /* position: relative; */
        display: flex;
        justify-content: flex-end;
        align-items: center;
    }

    .form-box {
        width: 90%;
        max-width: 450px;
        backdrop-filter: blur(20px);
        -webkit-backdrop-filter: blur(20px);
        padding: 50px 60px 70px;
        text-align: center;
        border-radius: 10px;
        margin-right: 100px;
        box-shadow: rgba(0, 0, 0, 0.56) 0px 22px 70px 4px;
    }

    .formHead {
        display: flex;
        justify-content: center;
        align-items: center;
        flex-direction: column;
    }

    .textfield {
        position: relative;
        border-bottom: 1.6px solid white;
        margin: 20px 0;
        width: 270px;
    }

    .inputfield {
        width: 270px;
        padding: 0 5px;
        height: 40px;
        font-size: 16px;
        border: none;
        background: none;
        outline: none;
        color: black;
    }

    .inputlabels {
        position: absolute;
        top: 50%;
        left: 5px;
        color: white;
        transform: translateY(-50%);
        font-size: 14px;
        pointer-events: none;
        transition: .4s;
    }

    .textfield span::before {
        content: '';
        position: absolute;
        top: 40px;
        left: 0;
        width: 0%;
        height: 2px;
        background: #fb7a29;
        transition: .4s;
    }

    .textfield .inputlabels::before {
        content: '';
        color: #fb7a29;
    }

    .inputfield:focus~.inputlabels,
    .inputfield:valid~.inputlabels {
        top: -5px;
        color: #fb7a29;
    }

    .inputfield:focus~span::before,
    .inputfield:valid~span::before {
        width: 100%;
    }

    .enquirybtn {
        width: 120px;
        height: 40px;
        /* background-color: #3c00a0; */
        background: radial-gradient(circle at 22.4% 21.7%, rgb(4, 189, 228) 0%, rgb(2, 83, 185) 100.2%);
        color: white;
        cursor: pointer;
        border: none;
        font-size: 16.5px;
        font-weight: 500;
        border-radius: 8px;
        margin-top: 10px;
        letter-spacing: 1.2px;
    }

    .iconstyles {
        position: absolute;
        right: 70px;
        font-size: 14px;
        cursor: pointer;
        transition: all .5s;
        color: white;
    }

    @media screen and (max-width: 768px) {
        .form-box {
            margin-right: 0;

        }

        .container {
            justify-content: center;
        } 
        
        .iconstyles {
        position: absolute;
        right: 0;
        font-size: 14px;
        cursor: pointer;
        transition: all .5s;
        color: #1f2e73;
    }
    }
</style>
<body>
    <div class="container">
        <div class="form-box">
            <img src="uploads/bikelogo.png" alt="" width="180px">
            <form method="post" action="adminLogin" id="form1">
                <div style="display: flex; justify-content: space-between; align-items: center;">
                    <div class="textfield">
                        <input class="inputfield" type="text" id="userName" name="userName" required>
                        <span></span>
                        <label class="inputlabels">USERNAME</label>
                    </div>
                    <div style="position: relative; margin-bottom: 10px;">
                        <i class="fa-solid fa-user iconstyles"></i>
                    </div>
                </div>

                <div style="display: flex; justify-content: space-between; align-items: center;">
                    <div class="textfield">
                        <input class="inputfield" type="password" required id="passWord" name="passWord">
                        <span></span>
                        <label class="inputlabels">PASSWORD</label>
                    </div>
                    <div style="position: relative;  margin-bottom: 10px;">
                        <i class="fa-solid fa-eye-slash iconstyles" id="eyeicon"></i>
                    </div>
                </div>

                <div style="margin-top: 20px; display:flex; align-items: center; justify-content: center;">
                    <button type="submit" class="enquirybtn">SUBMIT</button>
                </div>
            </form>
        </div>
    </div>

    <script src="https://code.jquery.com/jquery-3.4.1.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.0/dist/js/bootstrap.bundle.min.js"></script>
    <script src="lib/chart/chart.min.js"></script>
    <script src="lib/easing/easing.min.js"></script>
    <script src="lib/waypoints/waypoints.min.js"></script>
    <script src="lib/owlcarousel/owl.carousel.min.js"></script>
    <script src="lib/tempusdominus/js/moment.min.js"></script>
    <script src="lib/tempusdominus/js/moment-timezone.min.js"></script>
    <script src="lib/tempusdominus/js/tempusdominus-bootstrap-4.min.js"></script>
    <script src="js/main.js"></script>
    <script src="js/loginAdmin.js"></script>
    
       <script>
       
        let eyeicon = document.getElementById("eyeicon")
        let password = document.getElementById("passWord")

        eyeicon.onclick= function(){
            if(password.type == "password"){
                password.type = "text"
                eyeicon.classList.replace("fa-eye-slash", "fa-eye")
            }else{
                password.type = "passWord"
                eyeicon.classList.replace("fa-eye", "fa-eye-slash")

            }
        }
    </script>
    
</body>

</html>