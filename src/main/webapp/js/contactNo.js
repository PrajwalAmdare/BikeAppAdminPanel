document.addEventListener("DOMContentLoaded", function () {
    // Load toll-free numbers on page load
    loadTollFreeNumbers();
});

document.getElementById("saveBtn").addEventListener("click", function (e) {
    e.preventDefault(); // Prevent default form submission

    const phoneInput = document.getElementById("tollFreeNo");
    const phoneError = document.getElementById("phoneError");
    const phoneNumber = phoneInput.value.trim();

    // Validate phone number
    if (!/^\d{10}$/.test(phoneNumber)) {
        phoneError.style.display = "block";
        return; // Stop execution if validation fails
    } else {
        phoneError.style.display = "none";
    }

    // Prepare data for the request
    const requestData = {
        tollFreeNo: phoneNumber
    };

    // Send the data to the addPhoneNo URL
    fetch("addPhoneNo", {
        method: "POST",
        headers: {
            "Content-Type": "application/json",
        },
        body: JSON.stringify(requestData),
    })
        .then(response => response.json())
        .then(data => {
            if (data.status === "success") {
                alert(data.message);
                phoneInput.value = ""; // Clear the input field
                loadTollFreeNumbers(); // Refresh the phone numbers table
            } else {
                alert(data.message || "Error occurred while adding phone number.");
            }
        })
        .catch(error => {
            console.error("Error:", error);
            alert("An error occurred. Please try again later.");
        });
});

// Function to limit phone number to 10 digits
function validatePhoneNumber(input) {
    if (input.value.length > 10) {
        input.value = input.value.slice(0, 10); // Trim input to 10 digits
    }
}






function loadTollFreeNumbers() {
    fetch("getAllContactNo") // Updated API endpoint
        .then(response => {
            if (!response.ok) {
                throw new Error("Network response was not ok");
            }
            return response.json();
        })
        .then(data => {
            const tableBody = document.getElementById("bannerTableBody");
            tableBody.innerHTML = ""; // Clear existing rows

            data.forEach((tollFreeNo, index) => {
                const row = `
                    <tr>
                        <td>${index + 1}</td>
                        <td>${tollFreeNo.tollFreeNo}</td>
                        <td><button class="btn btn-danger btn-sm" onclick="deleteContactNo(${tollFreeNo.id}, this.closest('tr'))">Delete</button></td>
                    </tr>`;
                tableBody.innerHTML += row;
            });
        })
        .catch(error => {
            console.error("Error loading toll-free numbers:", error);
        });
}



// Function to delete a contact number
function deleteContactNo(id, row) {
	//alert(id);
    if (confirm('Are you sure you want to delete this Contact Number?')) {
        $.ajax({
            url: 'deleteContatNo', // Adjust your API endpoint if needed
            type: 'POST',
            contentType: 'application/json', // Specify JSON content type
            data: JSON.stringify({ id: id }), // Send the ID in JSON format
            success: function(response) {
                if (response === 'Contact No Deleted Successfully!!') {
                    alert('Contact Number deleted successfully.');
                    $(row).remove(); // Remove the row from the table
                } else {
                    alert('Failed to delete Contact Number: ' + response);
                }
            },
            error: function(xhr, status, error) {
                console.error('Error deleting Contact Number:', error);
                alert('An error occurred while deleting the Contact Number.');
            }
        });
    }
}
