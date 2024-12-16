function bannerImagesPreviews() {
	bannerImagesPreview.src = URL.createObjectURL(event.target.files[0]);
	bannerImagesPreview.style.height = "250px";
	bannerImagesPreview.style.width = "100%";
	bannerImagesPreview.style.margin = "0px"
	bannerImagesPreview.style.borderRadius = "20px"
}


function preview() {
	bannerImagesPreview.src = URL.createObjectURL(event.target.files[0]);
	bannerImagesPreview.style.height = "200px";
	bannerImagesPreview.style.width = "300px";

}


$(document).ready(function() {
	 fetchBannerImages();
    $('#saveBtn').click(function(event) {
        event.preventDefault();
        
        // Create a FormData object
        var formData = new FormData();

        // Get the file from the input field
        var fileInput = $('#bannerImages')[0].files[0];
        if (!fileInput) {
            alert("Please select a file before submitting.");
            return;
        }

        // Append the file to the FormData object with key 'photo'
        formData.append("photo", fileInput);

        // Perform AJAX request
        $.ajax({
            type: 'POST',
            url: 'saveBannerImage', // Ensure this matches your Spring Boot endpoint
            data: formData,
            processData: false, // Prevents jQuery from automatically transforming the data
            contentType: false, // Needed for FormData to work
            success: function(response) {
                alert(response.message); // Assuming the response contains a 'message' field
                location.reload();
            },
            error: function(xhr, status, error) {
                console.log(xhr.responseText);
                alert('An error occurred while saving the data.');
            }
        });
    });
});

let uploadDirectory;

$(document).ready(function () {
  // Fetch the upload directory from the server
  $.ajax({
    url: 'config/upload-directory',
    type: 'GET',
    success: function (response) {
      uploadDirectory = response; // Assign the directory value
      console.log('Upload Directory:', uploadDirectory);
    },
    error: function (xhr, status, error) {
      console.error('Error fetching upload directory:', error);
    }
  });
});

// Example: Using the fetched directory for image paths
function fetchBannerImages() {
  $.ajax({
    url: 'getAllBannerImages', // API endpoint
    type: 'GET',
    dataType: 'json',
    success: function (response) {
      if (response.status === 'success' && response.data.length > 0) {
        let bannerTableBody = $('#bannerTableBody');
        bannerTableBody.empty(); // Clear existing rows

        $.each(response.data, function (index, item) {
          let row = $('<tr></tr>'); // Create a new table row

          // Sr No column
          row.append('<td>' + (index + 1) + '</td>');

          // Image column with preview
          let imgCell = $('<td></td>');
          let img = $('<img />')
            .attr('src', uploadDirectory + '/' + item.bannerImages) // Use dynamic directory
            .attr('alt', 'Advertisment Image')
            .css({
              width: '300px',
              height: 'auto',
              cursor: 'pointer',
              border: '1px solid #ddd',
              borderRadius: '4px',
              padding: '5px'
            });
          imgCell.append(img);
          row.append(imgCell);

          // Action column (Edit and Delete)
          let actionCell = $('<td></td>');
          let deleteButton = $('<button></button>')
            .addClass('btn btn-danger')
            .text('Delete')
            .on('click', function () {
              deleteBannerImage(item.id, row);
            });

          actionCell.append(deleteButton);
          row.append(actionCell);

          // Append the row to the table body
          bannerTableBody.append(row);
        });
      } else {
        console.error('No Advertisment images found.');
      }
    },
    error: function (xhr, status, error) {
      console.error('Error fetching Advertisment images:', error);
    }
  });
}


function fetchBannerImages() {
  $.ajax({
    url: 'getAllBannerImages',  // API endpoint
    type: 'GET',
    dataType: 'json',
    success: function(response) {
      if (response.status === 'success' && response.data.length > 0) {
        let bannerTableBody = $('#bannerTableBody');
        bannerTableBody.empty(); // Clear existing rows

        // Loop through each banner image data and create rows
        $.each(response.data, function(index, item) {
          let row = $('<tr></tr>'); // Create a new table row

          // Sr No column
          row.append('<td>' + (index + 1) + '</td>');

          // Image column with preview
          let imgCell = $('<td></td>');
          let img = $('<img />')
            .attr('src', '/uploads/' + item.bannerImages)
            .attr('alt', 'Advertisment Image')
            .css({
              width: '300px',  // Adjust preview size
              height: 'auto',
              cursor: 'pointer',
              border: '1px solid #ddd',
              borderRadius: '4px',
              padding: '5px'
            });
          imgCell.append(img);
          row.append(imgCell);

          // Action column (Edit and Delete)
          let actionCell = $('<td></td>');

          let deleteButton = $('<button></button>')
            .addClass('btn btn-danger')
            .text('Delete')
            .on('click', function () {
              // Call delete API
              deleteBannerImage(item.id, row);
            });

          actionCell.append(deleteButton);
          row.append(actionCell);

          // Append the row to the table body
          bannerTableBody.append(row);
        });
      } else {
        console.error('No Advertisment images found.');
      }
    },
    error: function(xhr, status, error) {
      console.error('Error fetching Advertisment images:', error);
    }
  });
}

// Function to delete a banner image
function deleteBannerImage(id, row) {
  if (confirm('Are you sure you want to delete this Advertisment image?')) {
    $.ajax({
      url: 'deleteBannerImage',  // Adjust your API endpoint
      type: 'POST',
      data: { id: id },  // Pass the id as form data
      success: function(response) {
        if (response.status === 'success') {
          alert('Advertisment image deleted successfully.');
          row.remove(); // Remove the row from the table
        } else {
          alert('Failed to delete Advertisment image: ' + response.message);
        }
      },
      error: function(xhr, status, error) {
        console.error('Error deleting Advertisment image:', error);
        alert('An error occurred while deleting the Advertisment image.');
      }
    });
  }
}

