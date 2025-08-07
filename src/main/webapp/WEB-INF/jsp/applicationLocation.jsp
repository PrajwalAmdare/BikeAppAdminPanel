<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Choose Your City</title>

<!-- Choices.js CSS -->
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/choices.js/public/assets/styles/choices.min.css" />

<style>
    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background: #f4f7f8;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
        margin: 0;
    }

    .container {
        background: white;
        padding: 30px 40px;
        border-radius: 10px;
        box-shadow: 0 12px 25px rgba(0, 0, 0, 0.1);
        width: 320px;
        text-align: center;
    }

    h2 {
        margin-bottom: 20px;
        color: #333;
    }

    label {
        font-weight: 600;
        display: block;
        margin-bottom: 10px;
        color: #555;
        font-size: 1.1em;
        text-align: left;
    }

    select {
        width: 100%;
        padding: 12px 15px;
        border: 2px solid #ddd;
        border-radius: 6px;
        font-size: 1em;
        color: #333;
        transition: border-color 0.3s ease;
        outline: none;
        cursor: pointer;
    }

    select:focus {
        border-color: #007BFF;
        box-shadow: 0 0 5px #007BFF;
    }

    button {
        margin-top: 25px;
        padding: 12px 20px;
        width: 100%;
        background-color: #007BFF;
        border: none;
        border-radius: 6px;
        color: white;
        font-size: 1.1em;
        font-weight: 600;
        cursor: pointer;
        transition: background-color 0.3s ease;
    }

    button:hover {
        background-color: #0056b3;
    }
</style>
</head>
<body>

<div class="container">
    <h2>Choose Your City</h2>
    <form id="cityForm" action="#" method="post" onsubmit="return handleCitySubmit(event)">
        <label for="city">Select City:</label>
        <select name="city" id="city" required>
            <option value="" disabled selected>Loading cities...</option>
        </select>
        <button type="submit">Continue</button>
    </form>
</div>

<!-- Choices.js JS -->
<script src="https://cdn.jsdelivr.net/npm/choices.js/public/assets/scripts/choices.min.js"></script>

<script>
let cityChoices = null;

// Load cities dynamically from the server
async function loadCities() {
    const citySelect = document.getElementById("city");

    try {
        const response = await fetch("http://103.38.50.113:8080/BikeApp/getAllCitys", {
            method: "GET",
            headers: {
                "Accept": "application/json"
            }
        });

        if (!response.ok) throw new Error("Network response was not ok");

        const data = await response.json();

        if (!data.AllCitys || !Array.isArray(data.AllCitys) || data.AllCitys.length === 0) {
            alert("No city data returned.");
            return;
        }

        // Clear default options
        citySelect.innerHTML = "";

        // Add default placeholder
        const placeholder = document.createElement("option");
        placeholder.textContent = "--Select City--";
        placeholder.disabled = true;
        placeholder.selected = true;
        placeholder.value = "";
        citySelect.appendChild(placeholder);

        // Add city options
        data.AllCitys.forEach(city => {
            const option = document.createElement("option");
            option.value = city.districtName.toLowerCase().replace(/\s+/g, '_');
            option.textContent = city.districtName;
            citySelect.appendChild(option);
        });

        // Initialize Choices.js
        if (cityChoices) {
            cityChoices.destroy();
        }
        cityChoices = new Choices(citySelect, {
            searchEnabled: true,
            itemSelectText: '',
            shouldSort: false,
            placeholderValue: '--Select City--',
            searchPlaceholderValue: 'Search for a city...'
        });

    } catch (error) {
        console.error("Error loading cities:", error);
        alert("Unable to load cities from server.");
        citySelect.innerHTML = `<option value="" disabled selected>Error loading cities</option>`;
    }
}

function handleCitySubmit(event) {
    event.preventDefault();

    const citySelect = document.getElementById("city");
    const selectedValue = citySelect.value;

    if (!selectedValue) {
        alert("Please select a city.");
        return false;
    }

    // Get the display text (e.g., "Nagpur") instead of the value (e.g., "nagpur")
    const selectedText = citySelect.options[citySelect.selectedIndex].text;
    localStorage.setItem('selectedCity', selectedText);

    // Redirect to applicationHome
    window.location.href = `applicationHome`;
    return false;
}


// Load cities on DOM ready
document.addEventListener("DOMContentLoaded", loadCities);
</script>

</body>
</html>
