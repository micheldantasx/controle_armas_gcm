// Entry point for the build script in your package.json
import "@hotwired/turbo-rails"
import "./controllers"

// Import Tailwind CSS
import "tailwindcss"
import "autoprefixer"
import "postcss"

// Import jQuery and Bootstrap
import "jquery"
import "bootstrap"
import "@popperjs/core"

// Initialize Bootstrap tooltips and popovers
document.addEventListener("turbo:load", function() {
  var tooltipTriggerList = [].slice.call(document.querySelectorAll('[data-bs-toggle="tooltip"]'))
  var tooltipList = tooltipTriggerList.map(function (tooltipTriggerEl) {
    return new bootstrap.Tooltip(tooltipTriggerEl)
  })

  var popoverTriggerList = [].slice.call(document.querySelectorAll('[data-bs-toggle="popover"]'))
  var popoverList = popoverTriggerList.map(function (popoverTriggerEl) {
    return new bootstrap.Popover(popoverTriggerEl)
  })
})

// Configure Turbo
Turbo.session.drive = true
Turbo.session.visitable = true