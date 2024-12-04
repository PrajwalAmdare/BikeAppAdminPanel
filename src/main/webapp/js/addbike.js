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

        // Get selected values from dropdowns
        var brand = $('#brandInput').val();
        alert(brand);
        var model = $('#models').val();
        var variant = $('#veriant').val();

        // Log values to check if they're correct
        console.log("Brand:", brand);
        console.log("Model:", model);
        console.log("Variant:", variant);

        // Ensure that dropdown values are not null or undefined, use empty string if not selected
        formData.append("brand", brand && brand !== "Select Brand" ? brand : ""); // Set empty if 'Select Brand' is chosen
        formData.append("models", model && model !== "Select Model" ? model : ""); // Set empty if 'Select Model' is chosen
        formData.append("veriant", variant && variant !== "Select Variant" ? variant : ""); // Set empty if 'Select Variant' is chosen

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
                alert(response);
                location.reload();
            },
            error: function(xhr, status, error) {
                console.log(xhr.responseText);
                alert('An error occurred while saving the data.');
            }
        });
    });
});




$(document).ready(function () {
    // Toggle dropdowns
    $(".select-btn2").click(function () {
        $("#contentBrand").toggle(); // Show/hide the brand dropdown
    });

    $(".select-btn3").click(function () {
        $("#contentModel").toggle(); // Show/hide the model dropdown
    });

    $(".select-btn4").click(function () {
        $("#contentVariant").toggle(); // Show/hide the variant dropdown
    });

    // Handle the input field for brand search
    $("#brandInput").on("input", function () {
        filterDropdown($(this), "#contentBrand .options");
    });

    // Handle fuelType selection and fetch brands
    $(".select-btn1").on("click", function () {
        const selectedFuelType = $(".select-btn1 span").text();
        if (selectedFuelType && selectedFuelType !== "Select Fuel Type") {
            fetchBrandsByFuelType(selectedFuelType);
        } else {
            alert("Please select a fuel type first.");
        }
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
});

// Filter dropdown options based on input
function filterDropdown(input, optionsSelector) {
    const filterText = input.val().toLowerCase(); // Get the input text
    $(optionsSelector).children("li").each(function () {
        const text = $(this).text().toLowerCase(); // Get the text of each option
        $(this).toggle(text.includes(filterText)); // Show/hide the option based on the filter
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


// Populate a dropdown with data
function populateDropdown(selector, data, key) {
    const $dropdown = $(selector);
    $dropdown.empty(); // Clear existing options
    data.forEach(item => {
        $dropdown.append(`<li>${key ? item[key] : item}</li>`); // Add each item as a list element
    });
}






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
		
