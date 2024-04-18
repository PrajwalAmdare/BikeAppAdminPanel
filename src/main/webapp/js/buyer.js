function getAllBuyersData() {
		//alert("hello");
		$.ajax({
			type: "GET",
			contentType: "application/json",
			url: 'findAllBuyersData',
			success: function(data) {
				console.log(JSON.stringify(data));
				$("#tablebodydata").empty();
				const tableData1 = data.map(function(value, index) {
					return `
                        <tr>
                            <td style="text-align: center; font-size: 17px;">${index + 1}</td>
                            <td style="text-align: center; font-size: 17px;">${value.fullName}</td>
                            <td style="text-align: center; font-size: 17px;">${value.dateOfBirth}</td>
                            <td style="text-align: center; font-size: 17px;">${value.email}</td>
                            <td style="text-align: center; font-size: 17px;">${value.mobileNo}</td>
                            <td style="text-align: center; font-size: 17px;">${value.address}</td>
                            <td style="text-align: center;">
                                <button onclick="deleteBuyerById(${value.id})" class="fa fa-trash-o" style="font-size:15px;border:none;color:red;"></button>
                            </td>
                        </tr>`;
				}).join('');

				$("#tablebodydata").html(tableData1);
			},
			error: function(xhr, status, error) {
				console.error('Error fetching Feature data', error);
				alert("Error fetching Feature data: " + error); // Provide more specific error message
			}
		});
	}


//<button onclick="deleteBrandById(${value.id})" class="fa-regular fa-pen-to-square" style="font-size:15px;border:none;"></button>

function deleteBuyerById(id) {

	const obj = {
		id: parseInt(id)
	};
	if(confirm("Are you sure to delete press ok ")){
	$.ajax({
		type: "POST",
		contentType: "application/json",
		url: 'deleteBuyer',
		data: JSON.stringify(obj),
		success: function(response) {
			alert('Data Deleted Successfully..!!');
			location.reload();
		},
		error: function(error) {
			console.error('Error deleting purchase order:', error);
			console.log('Error Deleting Data');
		}
	});

	} else {
            alert("No Data Delete");
        }
}


function filterTable() {
	var input, filter, table, tr, td, i, txtValue;
	input = document.getElementById("input");
	filter = input.value.toUpperCase();
	table = document.getElementById("tablebodydata");
	tr = table.getElementsByTagName("tr");

	for (i = 0; i < tr.length; i++) {
		var fullName = tr[i].getElementsByTagName("td")[1];		
		
		

		if (fullName ) {
			var Name = fullName.textContent || fullName.innerText;

			var NameUpperCase = Name.toUpperCase();

			if (NameUpperCase.includes(filter) ) {
				tr[i].style.display = "";
			} else {
				tr[i].style.display = "none";
			}
		}
	}
}