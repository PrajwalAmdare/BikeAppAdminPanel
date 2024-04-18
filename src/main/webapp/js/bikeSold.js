//get all enquiry


$(document).ready(function() {
    function populateBikeSoldDetails() {
        $.ajax({
            type: "GET",
            contentType: "application/json",
            url: 'getAllBikeSoldData',
            success: function(data) {
                var j = 1;
                const tableData1 = data.map(function(value) {
                    // Check if bike1imagePreview is defined
                    const bikeimagePreview = value.bikeimagePreview ? `data:image/jpg;base64,${value.bikeimagePreview}` : ''; 

                    return (
                        `<tr style="text-align: center">
                            <td>${j++}</td>
                            <td>
                                <div style="display: flex; align-items: center; gap: 1rem; margin-top: 10px; text-align: center;">
                                    <img src="${bikeimagePreview}" alt="Bike Image" style="width: 40px; height: 40px; border-radius: 50%; object-fit: cover;">
                                    <label>${value.brand} ${value.variant}</label>
                                </div>
                            </td>
                            <td>${value.buyerName}</td>
                            <td>${value.sellerName}</td>
                            <td>${value.vehiclePrice}</td>
                            <td>${value.dateOfBikeSold}</td>
                           
                        </tr>`
                    );
                }).join('');
                const tableBody1 = $("#tableBodySold");
                tableBody1.html(tableData1);
            },
            error: function(xhr, status, error) {
                console.error('Error fetching Feature data', error);
                alert("Device control failed");
            }
        });
    }
    populateBikeSoldDetails();

});


function filterTable() {
	var input, filter, table, tr, td, i, txtValue;
	input = document.getElementById("input");
	filter = input.value.toUpperCase();
	table = document.getElementById("tableBodySold");
	tr = table.getElementsByTagName("tr");

	for (i = 0; i < tr.length; i++) {
		var BuyerName = tr[i].getElementsByTagName("td")[2];	
		var SellerName = tr[i].getElementsByTagName("td")[3];		
		
		

		if (BuyerName &&  SellerName) {
			var BName = BuyerName.textContent || BuyerName.innerText;
			var SName = SellerName.textContent || SellerName.innerText;

			var BNameUpperCase = BName.toUpperCase();
			var SNameUpperCase = SName.toUpperCase();

			if (BNameUpperCase.includes(filter)|| SNameUpperCase.includes(filter) ) {
				tr[i].style.display = "";
			} else {
				tr[i].style.display = "none";
			}
		}
	}
}