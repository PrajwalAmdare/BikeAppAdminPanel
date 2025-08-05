document.querySelectorAll('a[href^="#"]').forEach(anchor => {
    anchor.addEventListener('click', function (e) {
        e.preventDefault();
        const target = document.querySelector(this.getAttribute('href'));
        const offset = -85;
        const bodyRect = document.body.getBoundingClientRect().top;
        const elementRect = target.getBoundingClientRect().top;
        const elementPosition = elementRect - bodyRect;
        const offsetPosition = elementPosition + offset;

        window.scrollTo({
            top: offsetPosition,
            behavior: "smooth"
        });
    });
});




// active class for nav links
const navLinks = document.querySelectorAll('.custom-nav-link');

navLinks.forEach(link => {
    link.addEventListener('click', function () {
        navLinks.forEach(nav => nav.classList.remove('active')); // remove active from all
        this.classList.add('active'); // add active to clicked
    });
});



// banner slider
const navLinks2 = document.querySelectorAll('.nav-link');
navLinks2.forEach(link => {
    link.addEventListener('click', function () {
        navLinks2.forEach(nav => nav.classList.remove('active'));
        this.classList.add('active');
    });
});

document.addEventListener("DOMContentLoaded", () => {
        const apiURL = "http://103.38.50.113:8080/BikeApp/getAllBannerImages";
		const imageBasePath = "http://103.38.50.113:8080/BikeApp/uploads/";
		
        fetch(apiURL)
            .then(response => response.json())
            .then(data => {
                const banners = data.data;
                const carouselItems = document.getElementById("carouselItems");
                const indicators = document.getElementById("carouselIndicators");

                banners.forEach((item, index) => {
                    // Create carousel item
                    const div = document.createElement("div");
                    div.className = "carousel-item" + (index === 0 ? " active" : "");
                    div.innerHTML = `
                        <img src="${imageBasePath + item.bannerImages}" class="d-block w-100" alt="Banner ${index + 1}"
                             style="height: 600px; object-fit: cover;">
                    `;
                    carouselItems.appendChild(div);

                    // Create indicator
                    const button = document.createElement("button");
                    button.type = "button";
                    button.setAttribute("data-bs-target", "#heroCarousel");
                    button.setAttribute("data-bs-slide-to", index);
                    if (index === 0) {
                        button.classList.add("active");
                        button.setAttribute("aria-current", "true");
                    }
                    button.setAttribute("aria-label", `Slide ${index + 1}`);
                    indicators.appendChild(button);
                });
            })
            .catch(error => console.error("Error loading banner images:", error));
    });


flatpickr("#yearPicker", {
    dateFormat: "Y",
    plugins: [
      new flatpickr.plugins.yearSelect({
        shorthand: false,
        dateFormat: "Y",
      })
    ]
  });

  

