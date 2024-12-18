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


document.addEventListener("DOMContentLoaded", function() {

    // Get bike ID from URL
    const urlParams = new URLSearchParams(window.location.search);
    const bikeId = urlParams.get('id');
    
    // Ensure bikeId exists
    if (!bikeId) {
        alert("Bike ID is missing in the URL.");
        return;
    }

    // Fetch bike data using the API
    fetch(`getBikeDataBybikeId?bikeId=${bikeId}`)
        .then(response => {
            if (!response.ok) {
                throw new Error("Failed to fetch bike data.");
            }
            return response.json();
        })
        .then(data => {
            if (data.bikeData) {
                const bike = data.bikeData;
                console.log(JSON.stringify(bike));

                // Populate form fields 
                document.getElementById("bikeId").value = bike.id || "";
                document.getElementById("userId").value = bike.userId || "";
                document.getElementById("vehicalNo").value = bike.vehicalNo || "";
                document.getElementById("location").value = bike.location || "";
                document.getElementById("price").value = bike.price || "";
                document.getElementById("cityNameId").textContent = bike.cityName || "Select City";
                document.getElementById("brandInput").textContent = bike.brand || "Select Brand";
                document.getElementById("models").textContent = bike.models || "Select Model";
                document.getElementById("veriant").textContent = bike.veriant || "Select Variant";
                document.getElementById("year").value = bike.year || "";
                document.getElementById("drivenKms").value = bike.drivenKms || "";
                document.getElementById("rto").value = bike.rto || "";
                document.getElementById("serviceWarrenty").value = bike.serviceWarrenty || "";

                const fuelType = bike.fuel || "Select Fuel Type"; // Default value if no data
                const fuelSelect = document.getElementById("fuelType");
                fuelSelect.value = fuelType;

                // Set No. Of Owner dropdown value
                const noOfOwner = bike.noOfOwner || "1st Ownership"; // Default value if no data
                document.getElementById("noOfOwner").value = noOfOwner;

                // Set Show Bike On App dropdown value
                const vidharbhaFlag = bike.isInVidharbha || "YES"; // Default value if no data
                document.getElementById("vidharbhaFlag").value = vidharbhaFlag;

                // Set Insurance dropdown value
                document.getElementById("insurance").value = bike.insurance || "Yes";

                // Populate image previews
                document.getElementById("bike1imagePreview").src = `uploads/${bike.bike1imageName}`;
                document.getElementById("bike2imagePreview").src = `uploads/${bike.bike2imageName}`;
                document.getElementById("bike3imagePreview").src = `uploads/${bike.bike3imageName}`;
                document.getElementById("bike4imagePreview").src = `uploads/${bike.bike4imageName}`;
                
                // If fuel type is Petrol or Electric EV, fetch the brands on load
                if (fuelType === "Petrol" || fuelType === "Electric(EV)") {
                    fetchBrandsByFuelType(fuelType);
                }
            } else {
                alert("Bike data not found.");
            }
        })
        .catch(error => {
            console.error("Error fetching bike data:", error);
            alert("An error occurred while fetching the bike data.");
        });

    // Initialize city dropdown
    fetchAllCitys();

    

    // Handle dropdown toggle and selection logic
    $(".select-btn1").on("click", function() {
        $("#contentCityName").toggle(); // Toggle city dropdown
    });

    $(".select-btn2").click(function() {
        $("#contentBrand").toggle(); // Toggle brand dropdown
    });

    $(".select-btn3").click(function() {
        $("#contentModel").toggle(); // Toggle model dropdown
    });

    $(".select-btn4").click(function() {
        $("#contentVariant").toggle(); // Toggle variant dropdown
    });

    // Handle city selection
    $("#contentCityName").on("click", ".options li", function() {
        const selectedCity = $(this).text();
        $(".select-btn1 span").text(selectedCity);
        $("#contentCityName").hide();
    });

    // Initial Setup
    let fuelTypeSelected = false;
    let brandSelected = false;
    let modelSelected = false;

    // Handle fuel type change
    const fuelSelect = document.getElementById("fuelType");
    fuelSelect.addEventListener("change", function() {
        const selectedFuelType = fuelSelect.value;
        fuelTypeSelected = true;

        if (selectedFuelType === "Petrol" || selectedFuelType === "Electric(EV)") {
            fetchBrandsByFuelType(selectedFuelType); // Fetch and update the brand list based on selected fuel type
        } else {
            // Clear the brand dropdown if the fuel type is neither Petrol nor Electric EV
            const brandDropdown = document.getElementById("contentBrand").querySelector(".options");
            brandDropdown.innerHTML = ''; // Clear all options
            $(".select-btn2 span").text("Select Brand"); // Reset brand button text
        }
        
        // Reset the selected brand, model, and variant to the default text
        $(".select-btn2 span").text("Select Brand");
        $(".select-btn3 span").text("Select Model");
        $(".select-btn4 span").text("Select Variant");

        // Reset the flags for brand, model, and variant selection
        brandSelected = false;
        modelSelected = false;
    });

    // Handle brand change
    $("#contentBrand").on("click", ".options li", function() {
        const selectedBrand = $(this).text();
        $(".select-btn2 span").text(selectedBrand);
        $("#contentBrand").hide();
        
        // Fetch models for the selected brand
        fetchModelsByBrand(selectedBrand);

        // Reset the model and variant selection
        $(".select-btn3 span").text("Select Model");
        $(".select-btn4 span").text("Select Variant");

        // Update the flags for selection
        brandSelected = true;
        modelSelected = false;
    });

    // Handle model change
    $("#contentModel").on("click", ".options li", function() {
        const selectedModel = $(this).text();
        $(".select-btn3 span").text(selectedModel);
        $("#contentModel").hide();

        // Fetch variants for the selected model
        fetchVariantsByModel(selectedModel);

        // Update the flag for model selection
        modelSelected = true;

        // Reset the variant selection
        $(".select-btn4 span").text("Select Variant");
    });

    // Handle variant selection
    $("#contentVariant").on("click", ".options li", function() {
        const selectedVariant = $(this).text();
        $(".select-btn4 span").text(selectedVariant);
        $("#contentVariant").hide();
    });
    
    // Attach search listeners to filter dropdown options
    function attachSearchListeners() {
        $("#city-search").on("input", function() {
            filterDropdownOptions("#city-search", "#contentCityName .options");
        });
        $("#brand-search").on("input", function() {
            filterDropdownOptions("#brand-search", "#contentBrand .options");
        });
        $("#model-search").on("input", function() {
            filterDropdownOptions("#model-search", "#contentModel .options");
        });
        $("#verient-search").on("input", function() {
            filterDropdownOptions("#verient-search", "#contentVariant .options");
        });
    }

    attachSearchListeners();

    // Function to filter dropdown options based on search input
    function filterDropdownOptions(inputSelector, optionsSelector) {
        const searchValue = $(inputSelector).val().toLowerCase();
        $(optionsSelector + " li").each(function() {
            const optionText = $(this).text().toLowerCase();
            if (optionText.includes(searchValue)) {
                $(this).show();
            } else {
                $(this).hide();
            }
        });
    }

    // Populate dropdown with options
    function populateDropdown(selector, items) {
        const dropdown = $(selector);
        dropdown.empty(); // Clear existing options
        items.forEach(item => {
            const listItem = $("<li>").text(item).data("value", item.toLowerCase());
            dropdown.append(listItem);
        });
    }

    // Fetch all cities
    function fetchAllCitys() {
        $.ajax({
            type: "GET",
            url: "/getAllCitys", // Your API endpoint
            success: function(response) {
                if (response.AllCitys && Array.isArray(response.AllCitys)) {
                    const cityNames = response.AllCitys.map(item => item.districtName);
                    const sortedCityNames = cityNames.sort((a, b) => a.localeCompare(b));
                    populateDropdown("#contentCityName .options", sortedCityNames);
                } else {
                    console.error("Unexpected response format", response);
                }
            },
            error: function() {
                alert("Failed to fetch cities.");
            }
        });
    }

    // Fetch brands based on the selected fuel type
    function fetchBrandsByFuelType(fuelType) {
        $.ajax({
            type: "GET",
            url: "getBrandByFuelType", // Your API endpoint for fetching brands
            data: { fuelType: fuelType }, // Pass the selected fuel type as a parameter
            success: function(response) {
                if (response.allBrands && Array.isArray(response.allBrands)) {
                    // Clear previous brand options before updating
                    populateDropdown("#contentBrand .options", response.allBrands);
                } else {
                    console.error("Unexpected response format", response);
                }
            },
            error: function() {
                alert("Failed to fetch brands.");
            }
        });
    }
    
   

    // Fetch models based on the selected brand
    function fetchModelsByBrand(brand) {
		
        $.ajax({
            type: "GET",
            url: "getModelByBrand", // Your API endpoint for fetching models
            data: { brand: brand },
            success: function(response) {
                if (response.allModel && Array.isArray(response.allModel)) {
                    populateDropdown("#contentModel .options", response.allModel);
                } else {
                    console.error("Unexpected response format", response);
                }
            },
            error: function() {
                alert("Failed to fetch models.");
            }
        });
    }

    // Fetch variants based on the selected model
   // Fetch variants based on selected model
	function fetchVariantsByModel(model) {
		$.ajax({
			type: "GET",
			url: "getVariantByModel",
			data: { model: model },
			success: function(response) {
				if (response.allVariant && Array.isArray(response.allVariant)) {
					const variants = response.allVariant.map(item => item.variant);
					populateDropdown("#contentVariant .options", variants);
				} else {
					console.error("Unexpected response format", response);
				}
			},
			error: function() {
				alert("Failed to fetch variants.");
			}
		});
	}

});






document.getElementById("updateBikeForm").addEventListener("submit", function (event) {
    event.preventDefault();

    const formData = new FormData();

    // Add text fields
    formData.append("id", document.getElementById("bikeId").value || "");
    formData.append("year", document.getElementById("year").value || "");
    formData.append("drivenKms", document.getElementById("drivenKms").value || "");
    formData.append("location", document.getElementById("location").value || "");
    formData.append("vehicalNo", document.getElementById("vehicalNo").value || "");
    formData.append("price", document.getElementById("price").value || "");
    formData.append("insurance", document.getElementById("insurance").value || "Yes");
    formData.append("fuel", document.getElementById("fuelType").value || "Select Fuel Type");
    formData.append("noOfOwner", document.getElementById("noOfOwner").value || "1st Ownership");
    formData.append("rto", document.getElementById("rto").value || "");
    formData.append("statusOfBike", "Available");
    formData.append("vidharbhaFlag", document.getElementById("vidharbhaFlag").value || "YES");
    formData.append("serviceWarrenty", document.getElementById("serviceWarrenty").value || "");
    formData.append("cityName", document.getElementById("cityNameId").innerText || "Select City");
    formData.append("models", document.getElementById("models").innerText || "Select Model");
    formData.append("veriant", document.getElementById("veriant").innerText || "Select Variant");
    formData.append("brand", document.getElementById("brandInput").innerText || "Select Brand");

    // Add images (check for file input)
    const bike1image = document.getElementById("bike1image").files[0];
    const bike2image = document.getElementById("bike2image").files[0];
    const bike3image = document.getElementById("bike3image").files[0];
    const bike4image = document.getElementById("bike4image").files[0];

    if (bike1image) formData.append("bike1image", bike1image);
    if (bike2image) formData.append("bike2image", bike2image);
    if (bike3image) formData.append("bike3image", bike3image);
    if (bike4image) formData.append("bike4image", bike4image);

    const userId = document.getElementById("userId").value;

    // Send the request
    fetch(`/saveORupdateBike?userId=${userId}`, {
        method: "POST",
        body: formData
    })
    .then(response => response.json())
    .then(data => {
        console.log("Success:", data);
        alert(data.message); // Display response message
        window.location.href="/registered"
    })
    .catch(error => console.error("Error:", error));
});

document.addEventListener("DOMContentLoaded", function () {
    // Attach click event to the Delete button
    document.getElementById("deleteBtn").addEventListener("click", function () {
        // Get the bikeId from the URL
        const urlParams = new URLSearchParams(window.location.search);
        const bikeId = urlParams.get("id");

        if (!bikeId) {
            alert("Bike ID is missing in the URL!");
            return;
        }

        // Confirm deletion
        const confirmDelete = confirm("Are you sure you want to delete this bike?");
        if (!confirmDelete) {
            return;
        }

        // Send DELETE request to the server
        fetch("/deleteBikeDataById", {
            method: "POST", // Use POST as per your API
            headers: {
                "Content-Type": "application/x-www-form-urlencoded"
            },
            body: new URLSearchParams({ bikeId }) // Pass bikeId as a parameter
        })
            .then(response => response.json())
            .then(data => {
                if (data.status === "success") {
                    alert(data.message); // Show success message
                    // Optionally, redirect or update the UI
                    window.location.href = "/registered"; // Redirect to the bike list page
                } else {
                    alert(data.message || "Failed to delete the bike.");
                }
            })
            .catch(error => {
                console.error("Error deleting bike:", error);
                alert("An error occurred while deleting the bike. Please try again.");
            });
    });
});



