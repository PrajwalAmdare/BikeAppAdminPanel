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
					<td style="text-align: center; font-size: 17px;">${formatDateTime(buyer.createdAt)}</td>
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
			url: 'deleteBuyer?id=' + id, // send as request param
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

function formatDateTime(dateTimeStr) {
    if (!dateTimeStr) return "";

    const date = new Date(dateTimeStr);

    // Format time like "02:30AM"
    let hours = date.getHours();
    const minutes = date.getMinutes();
    const ampm = hours >= 12 ? 'PM' : 'AM';
    hours = hours % 12 || 12; // convert 0 -> 12
    const minutesStr = minutes < 10 ? '0' + minutes : minutes;
    const timeStr = hours + ':' + minutesStr + " "+ ampm;

    // Format date like "5th July 2025"
    const day = date.getDate();

    // Function to get ordinal suffix
    function getOrdinal(n) {
        if (n > 3 && n < 21) return 'th';
        switch (n % 10) {
            case 1: return "st";
            case 2: return "nd";
            case 3: return "rd";
            default: return "th";
        }
    }
    const dayWithOrdinal = day + getOrdinal(day);

    // Month full name
    const monthNames = [
        "January", "February", "March", "April", "May", "June",
        "July", "August", "September", "October", "November", "December"
    ];
    const month = monthNames[date.getMonth()];
    const year = date.getFullYear();

    return `${dayWithOrdinal} ${month} ${year} ${timeStr}`;
}

