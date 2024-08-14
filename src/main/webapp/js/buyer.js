function getAllBuyersData() {
			
		$.ajax({
			type: "GET",
			contentType: "application/json",
			url: 'getAllUserData',
			success: function(data) {
				console.log(JSON.stringify(data));
				$("#tableBodyBuyer").empty();
				const tableData1 = data.map(function(value, index) {
					return `<tr>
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

				$("#tableBodyBuyer").html(tableData1);
			},
			error: function(xhr, status, error) {
				console.error('Error fetching Buyer data', error);
				alert("Error fetching Buyer data: " + error);
			}
		});
	}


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
			console.error('Error deleting buyer:', error);
			console.log('Error Deleting Data');
		}
	});

	} else {
            alert("No Data Delete");
        }
}


function searchByColumn(columnIndex, inputId) {
    var input = document.getElementById(inputId);
    var filter = input.value.toUpperCase();
    var table = document.getElementById("tableBodyBuyer");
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