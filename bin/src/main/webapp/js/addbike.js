function bike1Preview() {
	bike1imagePreview.src = URL.createObjectURL(event.target.files[0]);
	bike1imagePreview.style.height = "170px";
	bike1imagePreview.style.width = "100%";
	bike1imagePreview.style.margin = "0px"
	bike1imagePreview.style.borderRadius = "20px"
}

function bike2Preview() {
	bike2imagePreview.src = URL.createObjectURL(event.target.files[0]);
	bike2imagePreview.style.height = "170px";
	bike2imagePreview.style.width = "100%";
	bike2imagePreview.style.margin = "0px"
	bike2imagePreview.style.borderRadius = "20px"
}

function bike3Preview() {
	bike3imagePreview.src = URL.createObjectURL(event.target.files[0]);
	bike3imagePreview.style.height = "170px";
	bike3imagePreview.style.width = "100%";
	bike3imagePreview.style.margin = "0px"
	bike3imagePreview.style.borderRadius = "20px"
}

function bike4Preview() {
	bike4imagePreview.src = URL.createObjectURL(event.target.files[0]);
	bike4imagePreview.style.height = "170px";
	bike4imagePreview.style.width = "100%";
	bike4imagePreview.style.margin = "0px"
	bike4imagePreview.style.borderRadius = "20px"
}


$(document).ready(function() {
    $('#saveBtn').click(function(event) {
        event.preventDefault();

        // Get form data
        var formData = new FormData();

       formData.append("cityName", document.getElementById("cityNameId").innerText); // Selected City
       
    formData.append("brand", document.getElementById("brandInput").innerText); // Selected Brand
    formData.append("models", document.getElementById("models").innerText); // Selected Model
    formData.append("veriant", document.getElementById("veriant").innerText); // Selected Variant

        // Append other form data
        formData.append("year", $('#year').val());
        formData.append("drivenKms", $('#drivenKms').val());
        formData.append("location", $('#location').val());
        formData.append("vehicalNo", $('#vehicalNo').val());
        formData.append("price", $('#price').val());
        formData.append("fuel", $('#fuelType').val());
        formData.append("noOfOwner", $('#noOfOwner').val());
        formData.append("rto", $('#rto').val());
        formData.append("insurance", $('#insurance').val());

        // Add userId with default value 0
        formData.append("userId", 1);

        // Handle file uploads
        var bike1Image = $('#bike1image')[0].files[0];
        var bike2Image = $('#bike2image')[0].files[0];
        var bike3Image = $('#bike3image')[0].files[0];
        var bike4Image = $('#bike4image')[0].files[0];

        if (bike1Image) formData.append("bike1image", bike1Image);
        if (bike2Image) formData.append("bike2image", bike2Image);
        if (bike3Image) formData.append("bike3image", bike3Image);
        if (bike4Image) formData.append("bike4image", bike4Image);

        // Make the AJAX request
      $.ajax({
    type: 'POST',
    url: '/saveORupdateBike',
    data: formData,
    processData: false,
    contentType: false,
    success: function(response) {
        if (response.status === "OK") {
            alert(response.message); // Success message from the API
            location.reload(); // Reload the page after success
        } else {
            alert("Error: " + response.message); // Handle API errors
        }
    },
    error: function(xhr, status, error) {
        console.error("Error: ", xhr.responseText); // Log the error details
        alert('An error occurred while saving the data. Please try again.');
    }
});

    });
});


    // Dropdown toggle and handlers
    $(".select-btn1").on("click", function () {
        $("#contentCityName").toggle(); // Toggle city dropdown
    });

    $(".select-btn2").click(function () {
        $("#contentBrand").toggle(); // Toggle brand dropdown
    });

    $(".select-btn3").click(function () {
        $("#contentModel").toggle(); // Toggle model dropdown
    });

    $(".select-btn4").click(function () {
        $("#contentVariant").toggle(); // Toggle variant dropdown
    });

    // Handle city selection
    $("#contentCityName").on("click", ".options li", function () {
        const selectedCity = $(this).text();
        $(".select-btn1 span").text(selectedCity);
        $("#contentCityName").hide();
        fetchBrandsByFuelType(selectedCity);
    });

    // Handle brand selection
    $("#contentBrand").on("click", ".options li", function () {
        const selectedBrand = $(this).text();
        $(".select-btn2 span").text(selectedBrand);
        $("#contentBrand").hide();
        fetchModelsByBrand(selectedBrand);
    });

    // Handle model selection
    $("#contentModel").on("click", ".options li", function () {
        const selectedModel = $(this).text();
        $(".select-btn3 span").text(selectedModel);
        $("#contentModel").hide();
        fetchVariantsByModel(selectedModel);
    });

    // Handle variant selection
    $("#contentVariant").on("click", ".options li", function () {
        const selectedVariant = $(this).text();
        $(".select-btn4 span").text(selectedVariant);
        $("#contentVariant").hide();
    });

// Generic function to populate dropdowns
// Generic function to populate dropdowns
function populateDropdown(selector, items) {
    const dropdown = $(selector);
    dropdown.empty(); // Clear existing options

    items.forEach(item => {
        const listItem = $("<li>").text(item).data("value", item.toLowerCase());
        dropdown.append(listItem);

        // Ensure event handlers work for new list items
        listItem.on("click", function () {
            const selectedItem = $(this).text();
            if (selector.includes("CityName")) {
                $(".select-btn1 span").text(selectedItem);
                $("#contentCityName").hide();
                fetchBrandsByFuelType(selectedItem);
            } else if (selector.includes("Brand")) {
                $(".select-btn2 span").text(selectedItem);
                $("#contentBrand").hide();
                fetchModelsByBrand(selectedItem);
            } else if (selector.includes("Model")) {
                $(".select-btn3 span").text(selectedItem);
                $("#contentModel").hide();
                fetchVariantsByModel(selectedItem);
            } else if (selector.includes("Variant")) {
                $(".select-btn4 span").text(selectedItem);
                $("#contentVariant").hide();
            }
        });
    });
}




// Fetch brands based on the selected fuel type
function fetchBrandsByFuelType() {
    var fuelType = document.getElementById('fuelType').value; // Get the selected fuel type

    // Check if a valid fuel type is selected
    if (!fuelType) {
        console.error("Fuel type is not selected.");
        return;
    }

    // Make the AJAX request to fetch brands based on fuel type
    $.ajax({
        type: "GET",
        url: "/getBrandByFuelType", // Your API endpoint for fetching brands
        data: { fuelType: fuelType }, // Pass the selected fuel type as a parameter
        success: function (response) {
            if (response.allBrands && Array.isArray(response.allBrands)) {
                populateDropdown("#contentBrand .options", response.allBrands);
            } else {
                console.error("Unexpected response format", response);
            }
        },
        error: function () {
            alert("Failed to fetch brands.");
        }
    });
}


// Fetch models based on the selected brand
function fetchModelsByBrand(brand) {
    $.ajax({
        type: "GET",
        url: "getModelByBrand", // Your API endpoint for fetching models
        data: { brand: brand }, // Pass the selected brand as a parameter
        success: function (response) {
            // Debugging the response to see its structure
            console.log("API Response for Models:", response);

            // Check if the response contains 'allModel' as an array
            if (response.allModel && Array.isArray(response.allModel)) {
                // Call the function to populate the models dropdown
                populateDropdown("#contentModel .options", response.allModel);
            } else {
                console.error("Unexpected response format", response);
            }
        },
        error: function () {
            alert("Failed to fetch models.");
        }
    });
}

// Fetch variants based on the selected model
function fetchVariantsByModel(model) {
    $.ajax({
        type: "GET",
        url: "getVariantByModel", // Your API endpoint for fetching variants
        data: { model: model }, // Pass the selected model as a parameter
        success: function (response) {
            // Debugging the response to see its structure
            console.log("API Response for Variants:", response);

            // Check if the response contains 'allVariant' as an array
            if (response.allVariant && Array.isArray(response.allVariant)) {
                // Extract only the variant names from the response
                const variants = response.allVariant.map(item => item.variant); // Assuming 'variant' is the correct field
                console.log("Variants extracted:", variants); // Debugging extracted variants

                // Call the function to populate the variants dropdown
                populateDropdown("#contentVariant .options", variants);
            } else {
                console.error("Unexpected response format", response);
            }
        },
        error: function () {
            alert("Failed to fetch variants.");
        }
    });
}




function fetchAllCitys() {
    $.ajax({
        type: "GET",
        url: "/getAllCitys", // Your API endpoint
        success: function (response) {
            // Debug the response to confirm the structure
            console.log("API Response for Cities:", response);

            // Check if the response contains 'AllCitys' as an array
            if (response.AllCitys && Array.isArray(response.AllCitys)) {
                // Extract only the district names
                const districtNames = response.AllCitys.map(item => item.districtName);
                console.log("District Names extracted:", districtNames);

                // Sort the district names alphabetically
                const sortedDistrictNames = districtNames.sort((a, b) => a.localeCompare(b));
                console.log("Sorted District Names:", sortedDistrictNames);

                // Populate the dropdown with the sorted district names
                populateDropdown("#contentCityName .options", sortedDistrictNames);
            } else {
                console.error("Unexpected response format", response);
            }
        },
        error: function () {
            alert("Failed to fetch cities.");
        }
    });
}


$(document).ready(function () {
    // Call fetchAllCitys when the page loads
    fetchAllCitys();

    // Other initialization logic, if any
});











//state


// get all brand in dropdown
/* $(document).ready(function() {
	//alert("hello");
	$.ajax({
		type: "GET",
		url: "getAllState",
		contentType: "application/json",

		asynch: false,
		success: function(data) {

			var state = "";

			for (var i = 0; i < data.length; i++) {
				state += "<option value = '" + data[i].stateId + "'>" + data[i].stateName + " </option>";
			}

			$("#state").append(state);


		},
		error: function() {
			alert("data not fetch");
		}
	});
});

function getDistrictAccordingToState() {
	var stateId = $("#state").val();
	//alert(stateId);

	$.get("getAllDistrictsByStateId",
		{ stateId: stateId },
		function(data) {
			var modelDrpdwon = $("#district");
			modelDrpdwon.empty();
			modelDrpdwon.append('<option value="">Select District</option>');
			$.each(data, function(index, model) {
				modelDrpdwon.append("<option value='" + model.districtName + "'>" + model.districtName + "</option>");
			});
		});*/
		
