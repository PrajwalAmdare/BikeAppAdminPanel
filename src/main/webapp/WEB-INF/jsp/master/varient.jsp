<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Varient</title>
<link rel="stylesheet" href="css/admin.css">
<script src="https://kit.fontawesome.com/ae73087723.js"
	crossorigin="anonymous"></script>
<link href='https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css'
	rel='stylesheet'>
<script
	src="https://cdnjs.cloudflare.com/ajax/libs/apexcharts/3.46.0/apexcharts.min.js"></script>
<link rel="stylesheet"
	href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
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
	<jsp:include page="../sidenav.jsp"></jsp:include>
	<section id="content">
		<jsp:include page="../header.jsp"></jsp:include>
		<main>
			<div class="Container">
				<h1
					style="margin-bottom: 30px; text-align: center; font-weight: 600; font-size: 30px">VARIENT
					MASTER</h1>
				<div>
<<<<<<< HEAD
				<form id="formid">
					<div class="mastercont2" style="margin-left: 20px">
						<div style="display: flex; flex-direction: column;">
							<label style="font-size: 13px; margin-bottom: 7px">Enter
								Varient</label> <input id="veriant" name="veriant" type="text" required="required"
								style="padding: 10px; border-radius: 5px; border: 1px solid #bfb8b8">
=======
					<form id="formid">
						<div class="cont2" style="margin-left: 20px">
							<div style="display: flex; flex-direction: column;">
								<label style="font-size: 13px; margin-bottom: 7px">Enter
									Varient</label> <input id="veriant" name="veriant" type="text"
									required="required"
									style="padding: 10px; border-radius: 5px; border: 1px solid #bfb8b8">
							</div>
						</div>
						<div
							style="margin-top: 50px; display: flex; justify-content: center;">
							<button id="saveVeriant"
								style="border-radius: 5px; width: 100px; color: #fff; border: none; padding: 10px; background-color: #4c8aed">Save</button>
>>>>>>> 7a2c84c355786dc5195f5efaaf191e32997ba615
						</div>
					</form>
				</div>
				<div class='TableContainer'>
					<div class="tablestyle">
						<table class='MainTable'>
							<thead class='tableheading'>
								<tr>
									<th>Sr No</th>
									<th>Varient</th>
									<th>Action</th>
								</tr>
							</thead>
							<tbody class='tablebody' id="tablebodydata">
								<tr>
									<td>1</td>
									<td></td>
									<td><a><i class="fa-regular fa-pen-to-square"
											style="color: #12e068; padding-right: 10px; font-size: 18px; margin-top: 20px"></i></a>
										<a><i class="fa-solid fa-trash"
											style="color: #eb070f; font-size: 18px; margin-top: 20px"></i></a></td>
								</tr>
							</tbody>
						</table>
					</div>
				</div>
				<div
					style="display: flex; justify-content: center; margin-top: 20px">
					<button id="saveBtn"
						style="cursor: pointer; background-color: #13d52d; color: #ffffff; border-radius: 5px; padding: 15px; width: 100px; border: none">Update</button>
				</div>
			</div>
		</main>
	</section>
	<script src="js/adminscript.js">
		
	</script>
	<script src="js/master.js"></script>
</body>
</html>