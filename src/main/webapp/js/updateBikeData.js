document.addEventListener("DOMContentLoaded", function () {
    // Get bike ID from URL
    const urlParams = new URLSearchParams(window.location.search);
    const bikeId = urlParams.get('id');

    // Ensure bikeId exists
    if (!bikeId) {
        alert("Bike ID is missing in the URL.");
        return;
    }

    // Fetch bike data using the API
    fetch(`/getBikeDataBybikeId?bikeId=${bikeId}`)
        .then(response => {
            if (!response.ok) {
                throw new Error("Failed to fetch bike data.");
            }
            return response.json();
        })
        .then(data => {
            if (data.bikeData) {
                const bike = data.bikeData;
                console.log(JSON.stringify(bike))
                // Populate form fields 
                document.getElementById("bikeId").value = bike.id || "";
                document.getElementById("vehicalNo").value = bike.vehicalNo || "";
                document.getElementById("location").value = bike.location || "";
                document.getElementById("price").value = bike.price || "";
                document.getElementById("cityNameId").textContent = bike.cityName || "Select City";
                console.log(bike.cityName)
                document.getElementById("brandInput").textContent = bike.brand || "Select Brand";
                console.log(bike.brand)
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

    // Fetch all cities
    function fetchAllCitys() {
        $.ajax({
            type: "GET",
            url: "/getAllCitys", // Your API endpoint
            success: function (response) {
                if (response.AllCitys && Array.isArray(response.AllCitys)) {
                    const cityNames = response.AllCitys.map(item => item.districtName);
                    const sortedCityNames = cityNames.sort((a, b) => a.localeCompare(b));
                    populateDropdown("#contentCityName .options", sortedCityNames);
                } else {
                    console.error("Unexpected response format", response);
                }
            },
            error: function () {
                alert("Failed to fetch cities.");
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

   // Fetch brands based on the selected fuel type
function fetchBrandsByFuelType() {
    const fuelType = document.getElementById('fuelType').value; // Get the selected fuel type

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

// Attach the onchange event to the fuelType dropdown
$(document).ready(function () {
    $("#fuelType").on("change", function () {
        fetchBrandsByFuelType();
    });
});


    // Fetch models based on selected brand
    function fetchModelsByBrand(brand) {
        $.ajax({
            type: "GET",
            url: "/getModelByBrand",
            data: { brand: brand },
            success: function (response) {
                if (response.allModel && Array.isArray(response.allModel)) {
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

    // Fetch variants based on selected model
    function fetchVariantsByModel(model) {
        $.ajax({
            type: "GET",
            url: "/getVariantByModel",
            data: { model: model },
            success: function (response) {
                if (response.allVariant && Array.isArray(response.allVariant)) {
                    const variants = response.allVariant.map(item => item.variant);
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
});
