<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Bike Details</title>
<script src="https://kit.fontawesome.com/ae73087723.js" crossorigin="anonymous"></script>
<link href='https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css' rel='stylesheet'>
<script src="https://cdnjs.cloudflare.com/ajax/libs/apexcharts/3.46.0/apexcharts.min.js"></script>
<link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
<script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.11.8/dist/umd/popper.min.js" integrity="sha384-I7E8VVD/ismYTF4hNIPjVp/Zjvgyol6VFvRkX/vR+Vc4jQkC+hVqc2pM8ODewa9r" crossorigin="anonymous"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.min.js" integrity="sha384-0pUGZvbkm6XF6gxjEnlmuGrJXVbNuzT9qBBavbLwCsOGabYfZo0T0to5eqruptLy" crossorigin="anonymous"></script>
<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.5.1/jquery.min.js"></script>
</head>
<body onload="getBikeEnquiryDetails(${param['id']});">
    <jsp:include page="sidenav.jsp"></jsp:include>
    <section id="content">
        <jsp:include page="header.jsp"></jsp:include>
        <main>
            <div>
                <h1 id="staticBackdropLabel" style="margin-bottom: 20px; margin-top: 20px">Bike Details</h1>
            </div>
            <div class="container2" style="grid-gap: 30px;">
                <div style="margin-top: 20px;">
                    <div class="image-gallery" id="gallery3">
                        <div style="display: flex; justify-content: center; flex-wrap: wrap; gap: 10px; margin-top: 20px;" class="thumbnails">
                            <div style="box-shadow: 1px 2px 1px rgb(212, 209, 209); border-radius: 7px;" class="thumbnail">
                                <img src="" id="bike1imagePreview" alt="3501" style="padding: 5px;">
                            </div>
                            <div style="box-shadow: 1px 2px 1px rgb(212, 209, 209); border-radius: 7px;" class="thumbnail">
                                <img src="" id="bike2imagePreview" alt="3502" style="padding: 5px;">
                            </div>
                            <div style="box-shadow: 1px 2px 1px rgb(212, 209, 209); border-radius: 7px;" class="thumbnail">
                                <img src="" id="bike3imagePreview" alt="3501" style="padding: 5px;">
                            </div>
                            <div style="box-shadow: 1px 2px 1px rgb(212, 209, 209); border-radius: 7px;" class="thumbnail">
                                <img src="" id="bike4imagePreview" alt="3502" style="padding: 5px;">
                            </div>
                        </div>
                    </div>
                    <div style="margin-top: 30px; margin-left: 25px;">
                        <div style="margin-top: 10px; border-bottom: 1px solid #a3a4a6; display: flex; justify-content: space-between;">
                            <h6 style="margin-left: 10px;">Vehicle No</h6>
                            <label style="margin-right: 10px;" id="vehicalNo"></label>
                        </div>
                        <div style="margin-top: 10px; border-bottom: 1px solid #a3a4a6; display: flex; justify-content: space-between;">
                            <h6 style="margin-left: 10px;">Kilometer Driven</h6>
                            <label style="margin-right: 10px;" id="drivenKms"></label>
                        </div>
                        <div style="margin-top: 10px; border-bottom: 1px solid #a3a4a6; display: flex; justify-content: space-between;">
                            <h6 style="margin-left: 10px;">Insurance Status/Validity</h6>
                            <label style="margin-right: 10px;" id="insurance"></label>
                        </div>
                    </div>
                </div>
                <div style="margin-top: 20px; margin-left: 30px">
                    <div>
                        <label style="padding-bottom: 20px; font-size: 36px; font-weight: 500" id="brand">Royal Enfield</label>
                        <label style="font-size: 36px; font-weight: 500; margin-left: 10px" id="models">Classic 350</label>
                        <h3>
                            <span style="color: #0274be">Price:</span> <label id="price"></label>
                        </h3>
                    </div>
                    <div style="display: grid; grid-template-columns: 1fr 1fr; line-height: 5px; margin-left: 10px; margin-right: 10px; padding: 5px; align-items: center; border: 1px solid #a3a4a6; border-radius: 7px; margin-top: 20px;">
                        <div>
                            <h6 style="font-size: 15px; color: #0274be;">Color</h6>
                            <label id="colour"></label>
                        </div>
                        <div style="border-left: 1px solid #a3a4a6; padding-right: 8%;">
                            <div style="padding-left: 20px">
                                <h6 style="font-size: 15px; color: #0274be;">Purchase Year</h6>
                                <label id="year"></label>
                            </div>
                        </div>
                    </div>
                    <div style="margin-top: 40px; box-shadow: 1px 2px 1px rgb(212, 209, 209); font-size: 13px">
                        <div>
                            <h2 style="margin-top: 30px;">Seller Details</h2>
                            <ul>
                                <li><label style="display: inline-block; width: 90px;">Name: </label><label id="sellername"></label></li>
                                <li><label style="display: inline-block; width: 90px;">Mobile No: </label><label id="phoneNo"></label></li>
                                <li><label style="display: inline-block; width: 90px;">Email Id: </label><label id="email"></label></li>
                                <li><label style="display: inline-block; width: 90px;">Address: </label><label id="location"></label></li>
                            </ul>
                        </div>
                    </div>
                </div>
            </div>
            <button type="button" class="btn btn-secondary" onclick="closeAndRedirect()" style="display: block; margin: 0 auto;">Close</button>
        </main>
    </section>
    <script src="js/adminscript.js"></script>
  <script type="text/javascript">
   function getBikeEnquiryDetails(id){
       $.ajax({
           type: "GET",
           contentType: "application/json",
           url: 'getBikeEnquiryDetailsById?id=' + id,
           success: function(data) {
               const bike1imageUrl = data[0].bike1imageName ? '/uploads/' + data[0].bike1imageName : '';
               const bike2imageUrl = data[0].bike2imageName ? '/uploads/' + data[0].bike2imageName : '';
               const bike3imageUrl = data[0].bike3imageName ? '/uploads/' + data[0].bike3imageName : '';
               const bike4imageUrl = data[0].bike4imageName ? '/uploads/' + data[0].bike4imageName : '';

               $('#bike1imagePreview').attr("src", bike1imageUrl);
               $('#bike2imagePreview').attr("src", bike2imageUrl);
               $('#bike3imagePreview').attr("src", bike3imageUrl);
               $('#bike4imagePreview').attr("src", bike4imageUrl);

               document.getElementById("vehicalNo").innerText = data[0].vehicalNo;
               document.getElementById("drivenKms").innerText = data[0].drivenKms;
               document.getElementById("insurance").innerText = data[0].insurance;
               document.getElementById("models").innerText = data[0].models;
               document.getElementById("price").innerText = data[0].price;
               document.getElementById("colour").innerText = data[0].colour;
               document.getElementById("year").innerText = data[0].year;
               document.getElementById("sellername").innerText = data[0].sellername;
               document.getElementById("phoneNo").innerText = data[0].phoneNo;
               document.getElementById("email").innerText = data[0].email;
               document.getElementById("location").innerText = data[0].location;
           },
           error: function(xhr, status, error) {
               if (xhr.status == 400) {
                   console.error('Bad request. Check the request parameters.');
               } else {
                   alert("Error Fetching Data");
               }
           }
       });
   }
</script>

    <script type="text/javascript">
    function closeAndRedirect() {
        window.location.href = 'enquiry';
    }
    </script>
</body>
</html>
