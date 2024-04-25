function bike1Preview() {
	bike1imagePreview.src = URL.createObjectURL(event.target.files[0]);
	bike1imagePreview.style.height = "200px";
    bike1imagePreview.style.width = "300px";
}

function bike2Preview() {
	bike2imagePreview.src = URL.createObjectURL(event.target.files[0]);
	bike2imagePreview.style.height = "200px";
    bike2imagePreview.style.width = "300px";
}

function bike3Preview() {
	bike3imagePreview.src = URL.createObjectURL(event.target.files[0]);
	bike3imagePreview.style.height = "200px";
    bike3imagePreview.style.width = "300px";
}

function bike4Preview() {
	bike4imagePreview.src = URL.createObjectURL(event.target.files[0]);
	bike4imagePreview.style.height = "200px";
    bike4imagePreview.style.width = "300px";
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
        formData.append("regState", $('#regState').val());
        formData.append("drivenKms", $('#drivenKms').val());
        formData.append("location", $('#location').val());
        formData.append("phoneNo", $('#phoneNo').val());
        formData.append("vehicalNo", $('#vehicalNo').val());
        formData.append("price", $('#price').val());
        formData.append("colour", $('#colour').val());
        formData.append("milliage", $('#milliage').val());
        formData.append("email", $('#email').val());
        formData.append("engineNo", $('#engineNo').val());
        formData.append("chassisNo", $('#chassisNo').val());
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

// get all brand in dropdown
$(document).ready(function() {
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
	
	$.get("/getModelByBrand",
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
	
	$.get("/getVariantByModel",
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
