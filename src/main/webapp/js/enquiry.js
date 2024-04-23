
function preview() {
	bike1imagePreview.src = URL.createObjectURL(event.target.files[0]);
	bike1imagePreview.style.height = "200px";
	bike1imagePreview.style.width = "300px";

}

//get all enquiry


$(document).ready(function() {
	function populateEnquiryDetails() {
		$.ajax({
			type: "GET",
			contentType: "application/json",
			url: 'getAllBickSellerData',
			success: function(data) {
				var j = 1;
				const tableData1 = data.map(function(value) {
					const bike1imagePreview = value.bike1imagePreview ? `data:image/jpg;base64,${value.bike1imagePreview}` : '';
					const bike2imagePreview = value.bike2imagePreview ? `data:image/jpg;base64,${value.bike2imagePreview}` : '';
					const bike3imagePreview = value.bike3imagePreview ? `data:image/jpg;base64,${value.bike3imagePreview}` : '';
					const bike4imagePreview = value.bike4imagePreview ? `data:image/jpg;base64,${value.bike4imagePreview}` : '';
					return (
						`<tr style="text-align: center">
                            <td>${j++}</td>
                            <td>
                                <div style="display: flex; align-items: center; gap: 1rem; margin-top: 10px; text-align: center;">
                                    <img src="${bike2imagePreview}" alt="Bike Image" style="width: 40px; height: 40px; border-radius: 50%; object-fit: cover;">
                                    <label>${value.brand} ${value.models}</label>
                                </div>
                            </td>
                            <td>${value.sellername}</td>
                            <td>${value.year}</td>
                            <td>${value.price}</td>
                            <td>${value.phoneNo}</td>
                            <td>
                                <a href="#" class="view-details" data-bs-toggle="modal" data-bs-target="#staticBackdrop"
                                    data-bike1imagePreview="${bike1imagePreview}" data-bike2imagePreview="${bike2imagePreview}" data-bike3imagePreview="${bike3imagePreview}" data-bike4imagePreview="${bike4imagePreview}"
                                     data-insurance="${value.insurance}" data-veriant="${value.veriant}"
                                    data-year="${value.year}" data-brand="${value.brand}" data-price="${value.price}"
                                    data-models="${value.models}"  data-vehicleno="${value.vehicalNo}" data-kms="${value.drivenKms}"
                                    data-colour="${value.colour}" data-sellername="${value.sellername}"
                                    data-phonenumber="${value.phoneNo}" data-email="${value.email}" data-location="${value.location}">
                                    <i class="fas fa-eye" type="button" style="padding-right: 10px;"></i>
                                </a>
                            </td>
                        </tr>`
					);
				}).join('');
				const tableBody1 = $("#tableBodySeller");
				tableBody1.html(tableData1);
			},
			error: function(xhr, status, error) {
				console.error('Error fetching Feature data', error);
				alert("Device control failed");
			}
		});
	}
	populateEnquiryDetails();

	$(document).on("click", ".view-details", function() {
		// Set the image source directly from data attribute
		$("#bike1imagePreview").attr("src", $(this).data("bike1imagePreview"));
		$("#veriant").text($(this).data("veriant"));
		$("#insurance").text($(this).data("insurance"));
		//$("#engineNo").text($(this).data("engine"));
		//$("#chassisNo").text($(this).data("chassis"));
		//$("#regState").text($(this).data("regstate"));
		$("#vehicalNo").text($(this).data("vehicleno"));
		$("#drivenKms").text($(this).data("kms"));
		$("#brand").text($(this).data("brand"));
		$("#models").text($(this).data("models"));
		$("#price").text($(this).data("price"));
		$("#colour").text($(this).data("colour"));
		//$("#milliage").text($(this).data("mileage"));
		$("#year").text($(this).data("year"));
		$("#sellername").text($(this).data("sellername"));
		$("#phoneNo").text($(this).data("phonenumber"));
		$("#email").text($(this).data("email"));
		$("#location").text($(this).data("location"));
	});
});

function searchByColumn(columnIndex, inputId) {
    var input = document.getElementById(inputId);
    var filter = input.value.toUpperCase();
    var table = document.getElementById("tableBodySeller");
    var tr = table.getElementsByTagName("tr");

    for (var i = 0; i < tr.length; i++) {
        var td = tr[i].getElementsByTagName("td")[columnIndex];
        if (td) {
            var txtValue = td.textContent || td.innerText; 
            if (txtValue.toUpperCase().includes(filter)) {
                tr[i].style.display = "";
            } else {
                tr[i].style.display = "none";
            }
        }
    }
}


/*function filterTable() {
	var input, filter, table, tr, td, i, txtValue;
	input = document.getElementById("input");
	filter = input.value.toUpperCase();
	table = document.getElementById("tableBodySeller");
	tr = table.getElementsByTagName("tr");

	for (i = 0; i < tr.length; i++) {
		var brand = tr[i].getElementsByTagName("td")[1];
		var customerName = tr[i].getElementsByTagName("td")[2];
		var yearOfPurchase = tr[i].getElementsByTagName("td")[3];
		var price = tr[i].getElementsByTagName("td")[4];
		var mobileno = tr[i].getElementsByTagName("td")[5];

		if (brand && customerName && yearOfPurchase && price && mobileno) {
			var brandName = brand.textContent || brand.innerText;
			var customer = customerName.textContent || customerName.innerText;
			var year = yearOfPurchase.textContent || yearOfPurchase.innerText;
			var priceOfBike = price.textContent || price.innerText;
			var mobile = mobileno.textContent || mobileno.innerText;

			var brandNameUpperCase = brandName.toUpperCase();
			var customerUpperCase = customer.toUpperCase();
			var yearUpperCase = year.toUpperCase();
			var priceOfBikeUpperCase = priceOfBike.toUpperCase();
			var mobileUpperCase = mobile.toUpperCase();

			if (brandNameUpperCase.includes(filter) || customerUpperCase.includes(filter) || yearUpperCase.includes(filter)|| priceOfBikeUpperCase.includes(filter)|| mobileUpperCase.includes(filter) ) {
				tr[i].style.display = "";
			} else {
				tr[i].style.display = "none";
			}
		}
	}
}*/




