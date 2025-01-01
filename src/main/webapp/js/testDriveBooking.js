document.addEventListener("DOMContentLoaded", () => {
  // API endpoint
  const apiUrl = "/getAllBookingData";

  // Fetch data from the API
  fetch(apiUrl)
    .then(response => {
      if (!response.ok) {
        throw new Error("Failed to fetch booking data");
      }
      return response.json();
    })
    .then(data => {
      if (data.status === "OK" && data.data && data.data.length > 0) {
        const bookings = data.data; // Extract bookings array
        populateTable(bookings);
      } else {
        console.error("No bookings available");
      }
    })
    .catch(error => {
      console.error("Error fetching booking data:", error);
    });
});

// Function to populate the table
function populateTable(bookings) {
  const tableBody = document.getElementById("tableBodySeller");

  // Clear existing rows
  tableBody.innerHTML = "";

  // Loop through bookings and create rows
  bookings.forEach((booking, index) => {
    const row = document.createElement("tr");

    // Create table cells
    row.innerHTML = `
      <td>${index + 1}</td>
      <td>${booking.userId || "N/A"}</td>
      <td>${booking.mobileNo || "N/A"}</td>
      <td>${booking.bikeId || "N/A"}</td>
      <td>${booking.bikeBrand || "N/A"}</td>
      <td>${booking.bikeModel || "N/A"}</td>
      <td>${booking.bikeVerient || "N/A"}</td>
      <td>${booking.bikePrice || "N/A"}</td>
      <td>${booking.bikeOwnerMobileNo || "N/A"}</td>
    `;

    // Append row to table body
    tableBody.appendChild(row);
  });
}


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
		var bikeVerient = tr[i].getElementsByTagName("td")[6];
		var bikePrice = tr[i].getElementsByTagName("td")[7];
		var bikeOwnerMobNo = tr[i].getElementsByTagName("td")[8];

		if (brand && customerName && yearOfPurchase && price && mobileno && bikeVerient && bikePrice && bikeOwnerMobNo ) {
			var brandName = brand.textContent || brand.innerText;
			var customer = customerName.textContent || customerName.innerText;
			var year = yearOfPurchase.textContent || yearOfPurchase.innerText;
			var priceOfBike = price.textContent || price.innerText;
			var mobile = mobileno.textContent || mobileno.innerText;
			var bikeVerient = bikeVerient.textContent || bikeVerient.innerText;
			var bikePrice = bikePrice.textContent || bikePrice.innerText;
			var bikeOwnerMobNo = bikeOwnerMobNo.textContent || bikeOwnerMobNo.innerText;

			var brandNameUpperCase = brandName.toUpperCase();
			var customerUpperCase = customer.toUpperCase();
			var yearUpperCase = year.toUpperCase();
			var priceOfBikeUpperCase = priceOfBike.toUpperCase();
			var mobileUpperCase = mobile.toUpperCase();
			var bikeVerientUpperCase = bikeVerient.toUpperCase();
			var bikePriceUpperCase = bikePrice.toUpperCase();
            var bikeOwnerMobNoUpperCase = bikeOwnerMobNo.toUpperCase();





			if (brandNameUpperCase.includes(filter) || customerUpperCase.includes(filter) || yearUpperCase.includes(filter)|| priceOfBikeUpperCase.includes(filter)|| mobileUpperCase.includes(filter)
			|| bikeVerientUpperCase.includes(filter) ||  bikePriceUpperCase.includes(filter) ||  bikeOwnerMobNoUpperCase.includes(filter) ) {
				tr[i].style.display = "";
			} else {
				tr[i].style.display = "none";
			}
		}
	}
}
