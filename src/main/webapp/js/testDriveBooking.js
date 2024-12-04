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
