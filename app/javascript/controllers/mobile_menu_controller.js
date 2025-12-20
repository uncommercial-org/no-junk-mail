import { Controller } from "@hotwired/stimulus"

// Mobile navigation menu toggle
export default class extends Controller {
  static targets = ["menu"]

  connect() {
    this.isOpen = false
  }

  toggle(event) {
    event.preventDefault()
    this.isOpen = !this.isOpen
    
    if (this.isOpen) {
      this.open()
    } else {
      this.close()
    }
  }

  open() {
    this.menuTarget.classList.remove("hidden")
    this.element.setAttribute("aria-expanded", "true")
    
    // Focus first link in menu for accessibility
    const firstLink = this.menuTarget.querySelector("a")
    if (firstLink) {
      firstLink.focus()
    }
  }

  close() {
    this.menuTarget.classList.add("hidden")
    this.element.setAttribute("aria-expanded", "false")
  }

  // Close menu when clicking outside
  clickOutside(event) {
    if (!this.element.contains(event.target) && this.isOpen) {
      this.close()
      this.isOpen = false
    }
  }

  // Close menu on Escape key
  keydown(event) {
    if (event.key === "Escape" && this.isOpen) {
      this.close()
      this.isOpen = false
      this.element.focus()
    }
  }
}