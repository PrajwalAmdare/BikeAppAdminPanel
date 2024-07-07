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
    $('#saveBtn').click(function(event){
        event.preventDefault();
        
        // Get form data
        var formData = new FormData();
        formData.append("sellername", $('#sellername').val());
        formData.append("brand", $('#brand').val());
        formData.append("year", $('#year').val());
        formData.append("models", $('#models').val());
        formData.append("veriant", $('#veriant').val());
        formData.append("drivenKms", $('#drivenKms').val());
        formData.append("location", $('#location').val());
        formData.append("phoneNo", $('#phoneNo').val());
        formData.append("vehicalNo", $('#vehicalNo').val());
        formData.append("price", $('#price').val());
        formData.append("colour", $('#colour').val());
        formData.append("email", $('#email').val());
        formData.append("fuel", $('#fuel').val());
        formData.append("noOfOwner", $('#noOfOwner').val());
        formData.append("rto", $('#rto').val());
        formData.append("state", $('#state').val());
        formData.append("district", $('#district').val());
       
        formData.append("insurance", $('#insurance').val());
        formData.append("bike1image", $('#bike1image')[0].files[0]);
        formData.append("bike2image", $('#bike2image')[0].files[0]);
        formData.append("bike3image", $('#bike3image')[0].files[0]);
        formData.append("bike4image", $('#bike4image')[0].files[0]);
        
        $.ajax({
            type: 'POST',
            url: '/saveORupdateBikeSeller',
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

  $(document).ready(function() {
            // Hide the brand dropdown initially
            
            $(".select-btn2").click(function () {
          $("#contentBrand").toggle();
        });
        
        
        
        
        });
        
        
        //Toggle content display on button click
	$("select-btn2").click(function() {
		$(this).siblings("#contentBrand").toggle();
	});
        
        
           

     function getBrandByFuelType(){
    var selectedFuelType = $("#fuelType").val();

    $.ajax({
        type: "GET",
        url: "getBrandByFuelType",
        data: { fuelType: selectedFuelType },
        success: function(data){
            console.log(data);
            var $options = $("#contentBrand .options");
            $options.empty();
            
            if (Array.isArray(data)) {
                // Sort the data alphabetically by brand name
                data.sort(function(a, b) {
                    return a.brand.localeCompare(b.brand);
                });

                data.forEach(function(item) {
                    $options.append(`<li>${item.brand}</li>`);
                });

                // Show the dropdown and attach click handler to new options
                $('#contentBrand').show();
                attachOptionClickHandler();
            } else {
                console.error('Unexpected data format:', data);
                alert("Error: Unexpected data format");
            }

            // Reset the selected brand text and clear the input field
            $('#selectedBrandText').text('Select Brand');
            $('#brandInput').val('');
        },
        error: function(xhr, status, error) {
            console.error('Error fetching brand data for dropdown', error);
            alert("Error fetching item data: " + error);
        }
    });
  }

        

function getModelByBrand(){
	var brandName = $("#contentBrand").val();
	alert(brandName);
}



 /*$(".select-btn3").click(function () {
          $("#contentModel").toggle();
        });

        $(".select-btn4").click(function () {
          $("#contentVariant").toggle();
        });
*/

// get all brand in dropdown
/*$(document).ready(function() {
	//alert("hello");
    $.ajax({
		 		type: "GET",
		 		url: "getAllBrand",
		 		contentType: "application/json",
		 		
		 		asynch: false,
		 		success: function(data){
		 			
		 			var brand ="";
		 			
		 			 for (var i = 0; i < data.length; i++) {
		 				brand += "<option value = '" + data[i].brand + "'>" + data[i].brand + " </option>";
					} 

		 			$("#brand").append(brand); 
		 			 
		 			
		 		},
		 		error: function(){
		 			alert("data not fetch");
		 		}
	 });
});

function getModelAccordingToBrand(){
	var brandName = $("#brand").val();
	//alert(brandName);
	
	$.get("getModelByBrand",
	       {brand: brandName}, 
	       function(data){
					var modelDrpdwon = $("#models");
					modelDrpdwon.empty();
					modelDrpdwon.append('<option value="">Select Model</option>');
					$.each(data,function(index,model){
						modelDrpdwon.append("<option value='"+model.model+"'>" +model.model+ "</option>");	
					});
				});
}

function getVariantAccordingToModel(){
	var modelName = $("#models").val();
	//alert(modelName);
	
	$.get("getVariantByModel",
	       {model: modelName}, 
	       function(data){
					var variantDrpdwon = $("#veriant");
					variantDrpdwon.empty();
					variantDrpdwon.append('<option value="">Select Variant</option>');
					$.each(data,function(index,veriant){
						variantDrpdwon.append("<option value='"+veriant.veriant+"'>" +veriant.veriant+ "</option>");	
					});
				});
}
*/


//state


// get all brand in dropdown
$(document).ready(function() {
	//alert("hello");
    $.ajax({
		 		type: "GET",
		 		url: "getAllState",
		 		contentType: "application/json",
		 		
		 		asynch: false,
		 		success: function(data){
		 			
		 			var state ="";
		 			
		 			 for (var i = 0; i < data.length; i++) {
		 				state += "<option value = '" + data[i].stateId + "'>" + data[i].stateName + " </option>";
					} 

		 			$("#state").append(state); 
		 			 
		 			
		 		},
		 		error: function(){
		 			alert("data not fetch");
		 		}
	 });
});

function getDistrictAccordingToState(){
	var stateId = $("#state").val();
	//alert(stateId);
	
	$.get("getAllDistrictsByStateId",
	       {stateId: stateId}, 
	       function(data){
					var modelDrpdwon = $("#district");
					modelDrpdwon.empty();
					modelDrpdwon.append('<option value="">Select District</option>');
					$.each(data,function(index,model){
						modelDrpdwon.append("<option value='"+model.districtName+"'>" +model.districtName+ "</option>");	
					});
				});
}