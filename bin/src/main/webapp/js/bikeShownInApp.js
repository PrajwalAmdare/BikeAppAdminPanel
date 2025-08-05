

function preview() {
	bike1imagePreview.src = URL.createObjectURL(event.target.files[0]);
	bike1imagePreview.style.height = "200px";
	bike1imagePreview.style.width = "300px";

}




// Define populateEnquiryDetails globally
function populateEnquiryDetails() {
    $.ajax({
        type: "GET",
        contentType: "application/json",
        url: 'getAllBikesDataShownInApp',
        success: function(response) {
            if (response.status === "success" && Array.isArray(response.data)) {
                let j = 1;
                 response.data.sort((a, b) => b.id - a.id);
                const tableData1 = response.data.map(function(value) {
                    // Construct the image URLs using the image names and folder path
                    const bike2imagePreview = value.bike2imageName ? `uploads/${value.bike2imageName}` : '';

                    return (
                        `<tr style="text-align: center;">
                            <td>${j++}</td>
                            <td>
                                <div style="display: flex; align-items: center; gap: 1rem; margin-top: 10px; text-align: center;">
                                    <img src="${bike2imagePreview}" alt="Bike Image" style="width: 40px; height: 40px; border-radius: 50%; object-fit: cover;">
                                    <label>${value.brand} ${value.models}</label>
                                </div>
                            </td>
                            <td>${value.id || 'N/A'}</td>
                            <td>${value.mobileNo || 'N/A'}</td>
                            <td>${value.year || 'N/A'}</td>
                            <td>${value.price || 'N/A'}</td>
                            <td>${value.cityName || 'N/A'}</td>
                            <td>
                                <button class="btn btn-danger" onclick="deleteBikeData(${value.id})">Delete</button>
                            </td>
                        </tr>`
                    );
                }).join('');

                const tableBody1 = $("#tableBodySeller");
                tableBody1.html(tableData1);
            } else {
                console.error('Invalid response format:', response);
                alert("Failed to fetch bike data.");
            }
        },
        error: function(xhr, status, error) {
            console.error('Error fetching bike data:', error);
            alert("Device control failed.");
        }
    });
}

// Define deleteBikeData globally
function deleteBikeData(bikeId) {
    if (confirm("Are you sure you want to delete this bike data?")) {
        $.ajax({
            type: "POST",
            url: "deleteBikeDataById",
            data: { bikeId: bikeId }, // Send the bikeId as a request parameter
            success: function(response) {
                if (response.status === "success") {
                    alert(response.message); // Display success message
                    populateEnquiryDetails(); // Refresh the bike list
                } else {
                    alert("Failed to delete bike data: " + response.message); // Display error message from backend
                }
            },
            error: function(xhr, status, error) {
                console.error('Error deleting bike data:', error);
                alert("An error occurred while deleting bike data.");
            }
        });
    }
}

$(document).ready(function() {
    // Initialize the table
    populateEnquiryDetails();
});









function filterTable() {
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
}


function filterTable1() {
  var input, filter, table, tr, td, i, txtValue;
  input = document.getElementById("input1");
  filter = input.value.toUpperCase();
  table = document.getElementById("tableBodySeller");
  tr = table.getElementsByTagName("tr");

  for (i = 0; i < tr.length; i++) {
    // Get the specific column (Bike ID column is assumed to be the first column)
    var bikeId = tr[i].getElementsByTagName("td")[2];

    if (bikeId) {
      var bikeIdValue = bikeId.textContent || bikeId.innerText;

      // Convert to string and make it case-insensitive
      var bikeIdUpperCase = bikeIdValue.toUpperCase();

      // If the Bike ID matches the search filter, show the row; otherwise, hide it
      if (bikeIdUpperCase.includes(filter)) {
        tr[i].style.display = "";
      } else {
        tr[i].style.display = "none";
      }
    }
  }
}


