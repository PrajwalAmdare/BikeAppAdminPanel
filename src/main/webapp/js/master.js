$(document).ready(function () {
  $("#saveBtn").click(function (event) {
    event.preventDefault();
    // Get form data
    var formData = {};
    $("#formid")
      .serializeArray()
      .forEach(function (item) {
        formData[item.name] = item.value;
      });
    console.log(JSON.stringify(formData));
    $.ajax({
      type: "POST",
      url: "addbrand",
      data: JSON.stringify(formData),
      contentType: "application/json",

      success: function (response) {
        alert(response);
        location.reload();
      },
      error: function (xhr, status, error) {
        console.log(xhr.responseText);
      },
    });
  });
});

$(document).ready(function () {
  function getAllBrands() {
    $.ajax({
      type: "GET",
      contentType: "application/json",
      url: "getAllBrand",
      success: function (response) {
        if (response.status === "OK" && response.data) {
          console.log(JSON.stringify(response));
          $("#tablebodydata").empty();

          const tableData1 = response.data
            .map(function (value, index) {
              return `
                        <tr>
                            <td>${index + 1}</td>
                            <td style="color: #c06c84; font-weight: 600;">${
                              value.fuelType
                            }</td>
                            <td class='text-primary' style="font-weight: 600;">${
                              value.brand
                            }</td>
                            <td>
                                <button onclick="deleteBrandById(${
                                  value.id
                                })" class="fa fa-trash-o" style="font-size:15px;border:none;color:red;"></button>
                            </td>
                        </tr>`;
            })
            .join("");

          $("#tablebodydata").html(tableData1);
        } else {
          console.error("Unexpected response format", response);
          alert("Failed to fetch brands: " + response.message);
        }
      },
      error: function (xhr, status, error) {
        console.error("Error fetching brands", error);
        alert("Error fetching brands: " + error); // Provide more specific error message
      },
    });
  }

  getAllBrands();
});


function deleteBrandById(id) {
  const obj = {
    id: parseInt(id),
  };
  if (confirm("Are you sure to delete press ok ")) {
    $.ajax({
      type: "POST",
      contentType: "application/json",
      url: "deleteBrand",
      data: JSON.stringify(obj),
      success: function (response) {
        alert("Data Deleted Successfully..!!");
        location.reload();
      },
      error: function (error) {
        console.error("Error deleting purchase order:", error);
        console.log("Error Deleting Data");
      },
    });
  } else {
    alert("No Data Delete");
  }
}

// get brand by fuelType

function getBrandByFuelType() {
    var selectedFuelType = $("#fuelType").val();
  
    $.ajax({
        type: "GET",
        url: "getBrandByFuelType",
        data: { fuelType: selectedFuelType },
        success: function(response) {
            console.log(response);
            $("#brand").empty();
            $("#brand").append(`<option value="">Select Brand</option>`);

            // Check if the response contains the 'allBrands' property and is an array
            if (response && Array.isArray(response.allBrands)) {
                response.allBrands.forEach(function(brand) {
                    $("#brand").append(`<option value="${brand}">${brand}</option>`);
                });
            } else {
                console.error('Unexpected response format:', response);
                alert("Error: Unexpected response format");
            }
        },
        error: function(xhr, status, error) {
            console.error('Error fetching brand data for dropdown:', error);
            alert("Error fetching brand data: " + error);
        }
    });
}


$(document).ready(function () {
  $("#saveModel").click(function (event) {
    event.preventDefault();
    // Get form data
    var formData = {};
    $("#formid")
      .serializeArray()
      .forEach(function (item) {
        formData[item.name] = item.value;
      });
    console.log(JSON.stringify(formData));
    $.ajax({
      type: "POST",
      url: "saveModel",
      data: JSON.stringify(formData),
      contentType: "application/json",

      success: function (response) {
        alert(response);
        location.reload();
      },
      error: function (xhr, status, error) {
        console.log(xhr.responseText);
      },
    });
  });
});


$(document).ready(function () {
  function getAllModelData() {
    $.ajax({
      type: "GET",
      contentType: "application/json",
      url: "getAllModelMasterData",
      success: function (data) {
        console.log(JSON.stringify(data));
        $("#modeltablebodydata").empty();
        const tableData1 = data
          .map(function (value, index) {
            return `
                        <tr>
                            <td>${index + 1}</td>
                            <td style="color: #c06c84; font-weight: 600;">${
                              value.fuelType
                            }</td>
                            <td class='text-primary' style="font-weight: 600;">${
                              value.brand
                            }</td>
                             <td class='text-primary' style="font-weight: 600;">${
                              value.model
                            }</td>
                             <td class='text-primary' style="font-weight: 600;">${
                              value.variant
                            }</td>
                            
                            <td>
                                <button onclick="deleteModelId(${
                                  value.id
                                })" class="fa fa-trash-o" style="font-size:15px;border:none;color:red;"></button>
                            </td>
                        </tr>`;
          })
          .join("");

        $("#modeltablebodydata").html(tableData1);
      },
      error: function (xhr, status, error) {
        console.error("Error fetching Feature data", error);
        alert("Error fetching Feature data: " + error); // Provide more specific error message
      },
    });
  }
  getAllModelData(brand);
});


function deleteModelId(id) {
  const obj = {
    id: parseInt(id),
  };
  if (confirm("Are you sure to delete press ok ")) {
    $.ajax({
      type: "POST",
      contentType: "application/json",
      url: "deleteModelByid",
      data: JSON.stringify(obj),
      success: function (response) {
        alert("Data Deleted Successfully..!!");
        location.reload();
      },
      error: function (error) {
        console.error("Error deleting purchase order:", error);
        console.log("Error Deleting Data");
      },
    });
  } else {
    alert("No Data Delete");
  }
}

function filterTable() {
	var input = document.getElementById("search");
	var filter = input.value.toUpperCase();
	var table = document.getElementById("tablebodydata");
	var rows = table.getElementsByTagName("tr");

	for (var i = 0; i < rows.length; i++) {
		var fuelTypeCell = rows[i].getElementsByTagName("td")[1];
		var brandCell = rows[i].getElementsByTagName("td")[2];
		

		if (fuelTypeCell && brandCell) {
			var fuelTypeText = fuelTypeCell.textContent || fuelTypeCell.innerText;
			var barndText = brandCell.textContent || brandCell.innerText;
			

			var fuelTypeTextUpperCase = fuelTypeText.toUpperCase();
			var barndTextUpperCase = barndText.toUpperCase();
			

			if (fuelTypeTextUpperCase.includes(filter) ||
				barndTextUpperCase.includes(filter))
				
				 {
				rows[i].style.display = "";
			} else {
				rows[i].style.display = "none";
			}
		}
	}
}

function filterModelTable() {
	var input = document.getElementById("search");
	var filter = input.value.toUpperCase();
	var table = document.getElementById("modeltablebodydata");
	var rows = table.getElementsByTagName("tr");

	for (var i = 0; i < rows.length; i++) {
		var fuelTypeCell = rows[i].getElementsByTagName("td")[1];
		var brandCell = rows[i].getElementsByTagName("td")[2];
		var modelCell = rows[i].getElementsByTagName("td")[3];
		var variantCell = rows[i].getElementsByTagName("td")[4];
		

		if (fuelTypeCell && brandCell && modelCell && variantCell) {
			var fuelTypeText = fuelTypeCell.textContent || fuelTypeCell.innerText;
			var barndText = brandCell.textContent || brandCell.innerText;
			var mdoelText = modelCell.textContent || modelCell.innerText;
			var variantText = variantCell.textContent || variantCell.innerText;
			

			var fuelTypeTextUpperCase = fuelTypeText.toUpperCase();
			var barndTextUpperCase = barndText.toUpperCase();
			var mdoelTexttUpperCase = mdoelText.toUpperCase();
			var variantTextUpperCase = variantText.toUpperCase();
			

			if (fuelTypeTextUpperCase.includes(filter) ||
				barndTextUpperCase.includes(filter)||
				mdoelTexttUpperCase.includes(filter) ||
				variantTextUpperCase.includes(filter))
				
				 {
				rows[i].style.display = "";
			} else {
				rows[i].style.display = "none";
			}
		}
	}
}





/*
// save variant

$(document).ready(function() {
    $('#saveVeriant').click(function(event){
        event.preventDefault();
         // Get form data
        var formData = {};
        $('#formid').serializeArray().forEach(function(item) {
            formData[item.name] = item.value;
        });
        console.log(JSON.stringify(formData));
        $.ajax({
            type: 'POST',
            url: 'addveriant',
            data: JSON.stringify(formData),
            contentType: 'application/json',
           
            success: function(response) {
                alert(response);
                location.reload();
            },
            error: function(xhr, status, error) {
                console.log(xhr.responseText);
            }
        });
    });
});

$(document).ready(function() {	
	function getAllVariant() {
		
		$.ajax({
			type: "GET",
			contentType: "application/json",
			url: 'getAllVeriant',
			success: function(data) {
				console.log(JSON.stringify(data));
				$("#tablebodydata").empty();
				const tableData1 = data.map(function(value, index) {
					return `
                        <tr>
                            <td style="text-align: center; font-size: 17px;">${index + 1}</td>
                            <td style="text-align: center; font-size: 17px;">${value.veriant}</td>
                            <td style="text-align: center;">
                                <button onclick="deleteBrandById(${value.id})" class="fa fa-trash-o" style="font-size:15px;border:none;color:red;"></button>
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
	getAllVariant(veriant);
	
});

function deleteVeriantById(id) {

	const obj = {
		id: parseInt(id)
	};
	if(confirm("Are you sure to delete press ok ")){
	$.ajax({
		type: "POST",
		contentType: "application/json",
		url: 'deleteVeriant',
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

*/
