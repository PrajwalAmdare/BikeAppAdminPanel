<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <title>Right Choice Bike Bazar — Add Bike</title>
  <meta name="viewport" content="width=device-width, initial-scale=1" />

  <!-- CSS -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css" rel="stylesheet"
        integrity="sha384-rbsA2VBKQhggwzxH7pPCaAqO46MgnOM80zW1RWuH61DGLwZJEdK2Kadq2F9CUG65" crossorigin="anonymous">
  <link rel="stylesheet" href="css/style.css">
  <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css" rel="stylesheet">
	

  <!-- flatpickr -->
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/flatpickr/dist/flatpickr.min.css">
  <script src="https://cdn.jsdelivr.net/npm/flatpickr"></script>

  <style>
    .form-section-title { font-weight: 700; margin-top: 1rem; margin-bottom: .5rem; }
    .img-side { width: 100%; height: 100%; object-fit: cover; }
  </style>
</head>
<body>

  <jsp:include page="applicationHeader.jsp" />

  <div class="container-fluid mt-lg-5" id="addBikePage">
    <div class="row" id="home">
      <!-- Side Image (desktop only) -->
      <div class="col-lg-4 p-0 d-none d-lg-block">
        <img src="./assets/buyBike.jpg" alt="Add Bike" class="img-side" />
      </div>

      <!-- Form Area -->
      <div class="col-lg-8 col-sm-12 col-12">
        <div class="pt-sm-5 pt-lg-0 pt-5">
          <h1 class="text-center text-lg-start mt-5">Add Bike</h1>
        </div>

        <!-- IMPORTANT: single, structured form -->
        <form id="addBikeForm" class="mt-4" enctype="multipart/form-data" autocomplete="off">
          <div class="row g-3">

            <!-- Fuel -->
            <div class="col-lg-4 col-sm-12">
              <label for="fuel" class="form-label">Fuel</label>
              <select class="form-select" id="fuel" name="fuel" required>
                <option value="" selected disabled>Select Fuel</option>
                <option>Petrol</option>
                <option>Electric(EV)</option>
                <option>Diesel</option>
              </select>
            </div>

            <!-- Brand -->
            <div class="col-lg-4 col-sm-12">
              <label for="brand" class="form-label">Brand</label>
              <select class="form-select" id="brand" name="brand" required>
                <option value="" selected disabled>Select Brand</option>
                <option>Bajaj</option><option>Hero</option><option>Honda</option>
                <option>JAWA</option><option>KTM</option><option>Piaggio</option>
                <option>TVS</option><option>Suzuki</option><option>Yamaha</option><option>OLA</option>
              </select>
            </div>

            <!-- Model -->
            <div class="col-lg-4 col-sm-12">
              <label for="models" class="form-label">Model</label>
              <input type="text" class="form-control" id="models" name="models" placeholder="Enter Model" required />
            </div>

            <!-- Variant (veriant per backend spelling) -->
            <div class="col-lg-4 col-sm-12">
              <label for="veriant" class="form-label">Variant</label>
              <input type="text" class="form-control" id="veriant" name="veriant" placeholder="Enter Variant" />
            </div>

            <!-- Year -->
            <div class="col-lg-4 col-sm-12">
              <label for="yearPicker" class="form-label">Year of Purchase</label>
              <input id="yearPicker" name="year" class="form-control" placeholder="Select Year" required />
            </div>

            <!-- Ownership -->
            <div class="col-lg-4 col-sm-12">
              <label for="noOfOwner" class="form-label">Ownership</label>
              <select class="form-select" id="noOfOwner" name="noOfOwner" required>
                <option value="" selected disabled>Select Ownership</option>
                <option>1st owner</option>
                <option>2nd owner</option>
                <option>3rd owner</option>
                <option>Other</option>
              </select>
            </div>

            <!-- Vehicle No -->
            <div class="col-lg-4 col-sm-12">
              <label for="vehicalNo" class="form-label">Vehicle Number</label>
              <input type="text" class="form-control" id="vehicalNo" name="vehicalNo" placeholder="e.g., MH-01 AB1234" required />
            </div>

            <!-- Location -->
            <div class="col-lg-4 col-sm-12">
              <label for="location" class="form-label">Location</label>
              <input type="text" class="form-control" id="location" name="location" placeholder="Enter Location" required />
            </div>

            <!-- Price -->
            <div class="col-lg-4 col-sm-12">
              <label for="price" class="form-label">Price (₹)</label>
              <input type="number" class="form-control" id="price" name="price" placeholder="Enter Price" required />
            </div>

            <!-- Driven Kms -->
            <div class="col-lg-4 col-sm-12">
              <label for="drivenKms" class="form-label">Driven Kilometers</label>
              <input type="number" class="form-control" id="drivenKms" name="drivenKms" placeholder="Enter KMs" required />
            </div>

            <!-- Insurance -->
            <div class="col-lg-4 col-sm-12">
              <label for="insurance" class="form-label">Insurance</label>
              <select class="form-select" id="insurance" name="insurance" required>
                <option value="" selected disabled>Insurance Validation</option>
                <option>yes</option>
                <option>no</option>
              </select>
            </div>

            <!-- RTO -->
            <div class="col-lg-4 col-sm-12">
              <label for="rto" class="form-label">RTO</label>
              <input type="text" class="form-control" id="rto" name="rto" placeholder="e.g., MH-01" />
            </div>

            <!-- City -->
            <div class="col-lg-4 col-sm-12">
              <label for="cityName" class="form-label">City</label>
              <input type="text" class="form-control" id="cityName" name="cityName" placeholder="Enter City" required />
            </div>

            <!-- Images -->
            <div class="col-12">
              <div class="form-section-title">Images</div>
            </div>

            <div class="col-lg-3 col-sm-6 col-12">
              <label for="bike1" class="form-label">Image 1</label>
              <input type="file" class="form-control" id="bike1" name="bike1imageName" accept="image/*" />
            </div>
            <div class="col-lg-3 col-sm-6 col-12">
              <label for="bike2" class="form-label">Image 2</label>
              <input type="file" class="form-control" id="bike2" name="bike2imageName" accept="image/*" />
            </div>
            <div class="col-lg-3 col-sm-6 col-12">
              <label for="bike3" class="form-label">Image 3</label>
              <input type="file" class="form-control" id="bike3" name="bike3imageName" accept="image/*" />
            </div>
            <div class="col-lg-3 col-sm-6 col-12">
              <label for="bike4" class="form-label">Image 4</label>
              <input type="file" class="form-control" id="bike4" name="bike4imageName" accept="image/*" />
            </div>

            <!-- Submit -->
            <div class="col-12 text-center mt-3">
              <button type="submit" id="saveBtn" class="btn btn-success">Save</button>
            </div>

          </div>
        </form>
      </div>
    </div>
  </div>

  <jsp:include page="applicationFooter.jsp" />

  <!-- JS -->
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.bundle.min.js"
          integrity="sha384-kenU1KFdBIe4zVF0s0G1M5b4hcpxyD9F7jL+jjXkk+Q2h455rYXK/7HAuoJl+0I4"
          crossorigin="anonymous"></script>

  <script>
    // Initialize flatpickr for Year
    document.addEventListener('DOMContentLoaded', function () {
      if (window.flatpickr) {
        flatpickr("#yearPicker", { dateFormat: "Y", allowInput: true });
      }
    });

 // Submit handler
    (function() {
      const formEl = document.getElementById('addBikeForm');
      const saveBtn = document.getElementById('saveBtn');
      const submitUrl = "http://103.38.50.113:8080/BikeApp/saveORupdateBike";

      // Helper to convert file to base64
      async function fileToBase64(file) {
        return new Promise((resolve, reject) => {
          const reader = new FileReader();
          reader.readAsDataURL(file);
          reader.onload = () => resolve(reader.result.split(',')[25]); // Base64 without metadata
          reader.onerror = error => reject(error);
        });
      }

      formEl.addEventListener('submit', async function(e) {
        e.preventDefault();

        // Simple required validation (unchanged)
        const requiredIds = [
          'fuel','brand','models','yearPicker','noOfOwner','vehicalNo',
          'location','price','drivenKms','insurance','cityName'
        ];
        for (const id of requiredIds) {
          const el = document.getElementById(id);
          if (!el || !el.value || el.value === '') {
            alert('Please fill: ' + (el ? el.previousElementSibling?.innerText || id : id));
            if (el && el.focus) el.focus();
            return;
          }
        }

        // Build JSON object with ALL backend-expected fields
        const data = {
          fuel: document.getElementById('fuel').value,
          brand: document.getElementById('brand').value,
          models: document.getElementById('models').value,
          veriant: document.getElementById('veriant').value || '',
          year: document.getElementById('yearPicker').value,
          noOfOwner: document.getElementById('noOfOwner').value,
          vehicalNo: document.getElementById('vehicalNo').value,
          location: document.getElementById('location').value,
          price: document.getElementById('price').value,
          drivenKms: document.getElementById('drivenKms').value,
          insurance: document.getElementById('insurance').value,
          rto: document.getElementById('rto').value || '',
          cityName: document.getElementById('cityName').value,
          statusOfBike: 'Available',
          serviceWarrenty: '6 MONTH WARRANTY | 1 SERVICE FREE',
          bike1imageName: null,  
          bike2imageName: null,
          bike3imageName: null,
          bike4imageName: null,
          soldPlatform: null,     
          finalAmount: null,      
          buyerId: null,          
          vidharbhaFlag: 'NO',    
          favoriteBikes: [],      
          soldBikes: []           
        };

        // Handle files as base64 (only if selected)
        const fileInputs = ['bike1', 'bike2', 'bike3', 'bike4'];
        for (const inputId of fileInputs) {
          const file = document.getElementById(inputId).files[0];
          if (file) {
            try {
              const base64 = await fileToBase64(file);
              data[`${inputId}imageName`] = base64; // e.g., bike1imageName: 'base64string'
            } catch (err) {
              console.error('File encoding error:', err);
              alert('Error encoding file. Please try again.');
              return;
            }
          }
        }

        // Button state
        const originalText = saveBtn.textContent;
        saveBtn.disabled = true;
        saveBtn.textContent = 'Saving...';

        let resp; // Declare resp here for scope in catch
        try {
          resp = await fetch(submitUrl, {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify(data)
          });

          // Parse response
          let result;
          const ct = resp.headers.get('content-type') || '';
          if (ct.includes('application/json')) {
            result = await resp.json();
          } else {
            const txt = await resp.text();
            try { result = JSON.parse(txt); } catch { throw new Error('Unexpected response: ' + txt); }
          }

          if (resp.ok && result.status === 'OK') {
            const newId = result?.data?.id || 'N/A';
            alert('Bike saved successfully! ID: ' + newId);
            formEl.reset();
          } else {
            alert(result?.message || 'Failed to save bike.');
          }
        } catch (err) {
          console.error('Fetch error:', err);
          // Log the full response for debugging
          if (resp && resp.text) {
            resp.text().then(text => console.log('Response body:', text));
          }
          alert('Error saving bike. Please try again.');
        } finally {
          saveBtn.disabled = false;
          saveBtn.textContent = originalText;
        }
      });
    })();

  </script>

  <!-- Your app JS (optional) -->
  <script src="js/script.js"></script>
</body>
</html>
