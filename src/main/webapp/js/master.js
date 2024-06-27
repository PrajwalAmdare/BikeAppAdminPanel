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
      success: function (data) {
        console.log(JSON.stringify(data));
        $("#tablebodydata").empty();
        const tableData1 = data
          .map(function (value, index) {
            return `
                        <tr>
                            <td>${index + 1}</td>
                            <td style="color: #c06c84; font-weight: 600;">${
                              value.brand
                            }</td>
                            <td class='text-primary' style="font-weight: 600;">${
                              value.model
                            }</td>
                             <td class='text-primary' style="font-weight: 600;">${
                               value.veriant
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
      },
      error: function (xhr, status, error) {
        console.error("Error fetching Feature data", error);
        alert("Error fetching Feature data: " + error); // Provide more specific error message
      },
    });
  }
  getAllBrands(brand);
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
