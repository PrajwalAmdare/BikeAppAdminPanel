//imagepreview
function preview() {
	bike1imagePreview.src = URL.createObjectURL(event.target.files[0]);
	bike1imagePreview.style.height = "200px";
	bike1imagePreview.style.width = "300px";

}

//get all enquiry


$(document).ready(function() {
    function populateEnquiryDetails() {
        $.ajax({
            type: "GET",
            contentType: "application/json",
            url: 'getAllBickSellerData',
            success: function(data) {
                var j = 1;
                const tableData1 = data.map(function(value) {
                    return (
                        `<tr style="text-align: center">
                            <td style="text-align: center;">${j++}</td>
                            <td>
                                <div style="display: flex; align-items: center; gap: 1rem; margin-top: 10px; text-align: center;">
                                    <img src="data:image/jpg;base64,${value.bike1imagePreview}" alt="Bike Image" style="width: 40px; height: 40px; border-radius: 50%; object-fit: cover;">
                                    <label>${value.brand}</label><label>${value.models}</label>
                                </div>
                            </td>
                            <td>${value.year}</td>
                            <td></td>
                            <td>${value.sellername}</td>
                            <td>${value.price}</td>
                            <td>
                                <a href="#" class="view-details" data-toggle="modal" data-target="#staticBackdrop" data-engine="${value.engineNo}" data-chassis="${value.chassisNo}" data-regstate="${value.regState}" data-vehicleno="${value.vehicalNo}" data-kms="${value.drivenKms}" data-colour="${value.colour}" data-mileage="${value.milliage}" data-sellername="${value.sellername}" data-phonenumber="${value.phoneNo}" data-email="${value.email}" data-location="${value.location}">
                                    <i class="fa-solid fa-eye" type="button" class="btn btn-primary" style="padding-right: 10px;"></i>
                                </a>
                            </td>
                        </tr>`
                    );
                }).join('');
                const tableBody1 = $("#tableBodySeller");
                tableBody1.html(tableData1);

                // Add click event listener to view details icon
                $(".view-details").click(function() {
                    $("#engineNo").text($(this).data("engine"));
                    $("#chassisNo").text($(this).data("chassis"));
                    $("#regState").text($(this).data("regstate"));
                    $("#vehicalNo").text($(this).data("vehicleno"));
                    $("#drivenKms").text($(this).data("kms"));
                    $("#brand").text($(this).data("brand"));
                    $("#models").text($(this).data("models"));
                    $("#price").text($(this).data("price"));
                    $("#colour").text($(this).data("colour"));
                    $("#milliage").text($(this).data("mileage"));
                    $("#year").text($(this).data("year"));
                    $("#sellername").text($(this).data("sellername"));
                    $("#phoneNo").text($(this).data("phonenumber"));
                    $("#email").text($(this).data("email"));
                    $("#location").text($(this).data("location"));
                });
            },
            error: function(xhr, status, error) {
                console.error('Error fetching Feature data', error);
                alert("Device control failed");
            }
        });
    }
    populateEnquiryDetails();
});




$(document).ready(function() {
        function populateEnquiryDetails() {
            $.ajax({
                type: "GET",
                contentType: "application/json",
                url: 'getAllBickSellerData',
                success: function(data) {
                    var j = 1;
                    const tableData1 = data.map(function(value) {
                        return (
                            `<tr style="text-align: center">
                                <td style="text-align: center;">${j++}</td>
                                <td>
                                    <div style="display: flex; align-items: center; gap: 1rem; margin-top: 10px; text-align: center;">
                                        <img src="data:image/jpg;base64,${value.bike1imagePreview}" alt="Bike Image" style="width: 40px; height: 40px; border-radius: 50%; object-fit: cover;">
                                        <label>${value.brand}</label><label>${value.models}</label>
                                    </div>
                                </td>
                                <td>${value.year}</td>
                                <td></td>
                                <td>${value.sellername}</td>
                                <td>${value.price}</td>
                                <td>
                                    <a href="#" class="view-details" data-bs-toggle="modal" data-bs-target="#staticBackdrop" data-engine="${value.engineNo}" data-chassis="${value.chassisNo}" data-regstate="${value.regState}" data-vehicleno="${value.vehicalNo}" data-kms="${value.drivenKms}" data-colour="${value.colour}" data-mileage="${value.milliage}" data-sellername="${value.sellername}" data-phonenumber="${value.phoneNo}" data-email="${value.email}" data-location="${value.location}">
                                        <i class="fas fa-eye" type="button" style="padding-right: 10px;"></i>
                                    </a>
                                </td>
                            </tr>`
                        );
                    }).join('');
                    const tableBody1 = $("#tableBodySeller");
                    tableBody1.html(tableData1);
                },
                error: function(xhr, status, error) {
                    console.error('Error fetching Feature data', error);
                    alert("Device control failed");
                }
            });
        }
        populateEnquiryDetails();

        // Add click event listener to view details icon using event delegation
        $(document).on("click", ".view-details", function() {
           $("#engineNo").text($(this).data("engine"));
                    $("#chassisNo").text($(this).data("chassis"));
                    $("#regState").text($(this).data("regstate"));
                    $("#vehicalNo").text($(this).data("vehicleno"));
                    $("#drivenKms").text($(this).data("kms"));
                    $("#brand").text($(this).data("brand"));
                    $("#models").text($(this).data("models"));
                    $("#price").text($(this).data("price"));
                    $("#colour").text($(this).data("colour"));
                    $("#milliage").text($(this).data("mileage"));
                    $("#year").text($(this).data("year"));
                    $("#sellername").text($(this).data("sellername"));
                    $("#phoneNo").text($(this).data("phonenumber"));
                    $("#email").text($(this).data("email"));
                    $("#location").text($(this).data("location"));
        });
    });



// Sidebar DropDown

const sidebar = document.getElementById("sidebar")


sidebar.addEventListener('mouseleave', function() {
	if (this.classList.contains('hide')) {
		allDropDown.forEach(item => {
			const a = item.parentElement.querySelector('a:first-child');
			a.classList.remove('active')
			item.classList.remove('show')
		})
	}
})


const profile = document.querySelector('.navcont .profile');
const imgProf = profile.querySelector('.profimg')
const dropdownProfile = profile.querySelector('.profile-link')

imgProf.addEventListener('click', function(e) {
	e.stopPropagation(); // Prevent the click event from propagating to the window
	dropdownProfile.classList.toggle('show');
	// Hide the message dropdown if it's open
	const message = document.querySelector('.navcont .message');
	const dropdownMsg = message.querySelector('.msg-link');
	if (dropdownMsg.classList.contains('show')) {
		dropdownMsg.classList.remove('show');
	}
});



// Sidebar Collaspse
const toggleSidebar = document.querySelector('.navcont .toggle-sidebar');

toggleSidebar.addEventListener('click', function() {
	sidebar.classList.toggle('hide')
})



// tabs switch toggle

const allLinks = document.querySelectorAll(".tabs a")

allLinks.forEach((elem) => {
	elem.addEventListener("click", function() {
		const hrefLinkClick = elem.href;

		allLinks.forEach((link) => {
			if (link.href == hrefLinkClick) {
				link.classList.add("active")
			} else {
				link.classList.remove("active")
			}
		})
	})
})


// Scroll navbar box shadow
var navbar = document.querySelector('.navcont');

// Function to toggle the 'scrolled' class based on scroll position
function toggleNavbarShadow() {
	if (window.scrollY > 0) {
		navbar.classList.add('scrolled');
	} else {
		navbar.classList.remove('scrolled');
	}
}

// Add scroll event listener to window
window.addEventListener('scroll', toggleNavbarShadow);

// Initial check in case the page is already scrolled when loaded
toggleNavbarShadow();




// view image from image upload

const dropArea = document.getElementById("drop-area");
const inputFile = document.getElementById("input-file");
const imgView = document.getElementById("img-view");


inputFile.addEventListener("change", uploadImage);

function uploadImage() {
	let imgLink = URL.createObjectURL(inputFile.files[0]);
	imgView.style.backgroundImage = `url(${imgLink})`
	imgView.textContent = "";
	imgView.style.border = 0
}

dropArea.addEventListener("dragover", function(e) {
	e.preventDefault()
})

dropArea.addEventListener("drop", function(e) {
	e.preventDefault()
	inputFile.files = e.dataTransfer.files;
	uploadImage()
})

function changeImage(newImageSrc, selectedThumbnail) {
	var galleryId = selectedThumbnail.closest('.image-gallery').id;
	var bigImage = document.getElementById(galleryId).querySelector('.big-image img');
	bigImage.src = newImageSrc;

	var thumbnails = document.getElementById(galleryId).querySelectorAll('.thumbnail');
	thumbnails.forEach(function(thumbnail) {
		thumbnail.classList.remove('selected');
	});

	selectedThumbnail.classList.add('selected');
}
