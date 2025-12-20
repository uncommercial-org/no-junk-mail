import { Controller } from "@hotwired/stimulus"

// Form controller with client-side validation and accessibility enhancements
export default class extends Controller {
  connect() {
    this.element.addEventListener("submit", this.handleSubmit.bind(this))
  }

  handleSubmit(event) {
    if (!this.validateForm()) {
      event.preventDefault()
      this.focusFirstError()
    }
  }

  validateForm() {
    let isValid = true
    const requiredFields = this.element.querySelectorAll("[required]")
    
    requiredFields.forEach(field => {
      if (!field.value.trim()) {
        this.showError(field, "This field is required")
        isValid = false
      } else if (field.type === "email" && !this.isValidEmail(field.value)) {
        this.showError(field, "Please enter a valid email address")
        isValid = false
      } else {
        this.clearError(field)
      }
    })

    return isValid
  }

  isValidEmail(email) {
    return /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email)
  }

  showError(field, message) {
    field.classList.add("border-red-500")
    field.setAttribute("aria-invalid", "true")
    
    // Find or create error message element
    let errorEl = field.parentNode.querySelector(".js-error-message")
    if (!errorEl) {
      errorEl = document.createElement("p")
      errorEl.className = "form-error js-error-message"
      errorEl.setAttribute("role", "alert")
      field.parentNode.appendChild(errorEl)
    }
    errorEl.textContent = message
    
    // Associate error with field for screen readers
    const errorId = `error-${field.id || Math.random().toString(36).substr(2, 9)}`
    errorEl.id = errorId
    field.setAttribute("aria-describedby", errorId)
  }

  clearError(field) {
    field.classList.remove("border-red-500")
    field.removeAttribute("aria-invalid")
    
    const errorEl = field.parentNode.querySelector(".js-error-message")
    if (errorEl) {
      errorEl.remove()
    }
  }

  focusFirstError() {
    const firstError = this.element.querySelector("[aria-invalid='true']")
    if (firstError) {
      firstError.focus()
      
      // Announce error to screen readers
      this.announceError("Please correct the errors in the form")
    }
  }

  announceError(message) {
    const announcement = document.createElement("div")
    announcement.setAttribute("role", "alert")
    announcement.setAttribute("aria-live", "assertive")
    announcement.className = "sr-only"
    announcement.textContent = message
    document.body.appendChild(announcement)
    
    setTimeout(() => {
      announcement.remove()
    }, 1000)
  }
}