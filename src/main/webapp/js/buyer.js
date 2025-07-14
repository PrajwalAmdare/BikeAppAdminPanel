function getAllBuyersData() {
	$.ajax({
		type: "GET",
		contentType: "application/json",
		url: 'findAllRegistarUserData',
		success: function(response) {
			let buyers = response.data;

			console.log("Fetched", buyers.length, "buyers");
			$("#tableBodyBuyer").empty();

			if (buyers.length > 0 && buyers[0].mobileNo === "Admin") {
				buyers.shift(); // Remove the "Admin" entry
			}

			// ✅ Reverse the list to show last entry first
			buyers.reverse();

			let tableRows = buyers.map((buyer, i) => `
				<tr>
					<td style="text-align: center; font-size: 17px;">${i + 1}</td>
					<td style="text-align: center; font-size: 17px;">${buyer.id}</td>
					<td style="text-align: center; font-size: 17px;">${buyer.mobileNo}</td>
					<td style="text-align: center; font-size: 17px;">${buyer.createdAt}</td> 
					<td style="text-align: center; font-size: 17px;">${buyer.city}</td> 
					<td style="text-align: center;">
						<button onclick="deleteBuyerById(${buyer.id})" class="fa fa-trash-o" style="font-size:15px;border:none;color:red;"></button>
					</td>
				</tr>
			`).join('');

			$("#tableBodyBuyer").html(tableRows);
		},
		error: function(xhr, status, error) {
			console.error('Error fetching Buyer data', error);
			alert("Error fetching Buyer data: " + error);
		}
	});
}


function deleteBuyerById(id) {
	if (confirm("Are you sure to delete press ok ")) {
		$.ajax({
			type: "POST",
			url: 'deleteBuyer?userId=' + id, // send as request param
			success: function(response) {
				alert('Data Deleted Successfully..!!');
				getAllBuyersData();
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

// Event Listener for Records Dropdown
document.getElementById("exampleFormControlSelect1").addEventListener("change", function() {
	const selectedValue = parseInt(this.value); // Get the selected number of records
	filterTable(selectedValue); // Call the filter function with the selected value
});

/**
 * Function to filter and display table rows based on the selected number of records.
 * @param {number} recordsToShow - The number of records to display.
 */
function filterTable(recordsToShow) {
	const tableBody = document.getElementById("tableBodyBuyer");
	const allRows = tableBody.querySelectorAll("tr"); // Get all rows in the table body

	// Loop through all rows and show/hide based on the index
	allRows.forEach((row, index) => {
		if (index < recordsToShow) {
			row.style.display = ""; // Show the row
		} else {
			row.style.display = "none"; // Hide the row
		}
	});
}
