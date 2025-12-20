import { Controller } from "@hotwired/stimulus"

// Animated counter that fetches statistics from the API
// and animates the numbers counting up
export default class extends Controller {
  static targets = ["totalRequests", "co2Saved", "pdfDownloads"]
  static values = {
    url: String,
    duration: { type: Number, default: 2000 },
    refreshInterval: { type: Number, default: 60000 } // Refresh every minute
  }

  connect() {
    this.animateCounters()
    this.startAutoRefresh()
  }

  disconnect() {
    this.stopAutoRefresh()
  }

  animateCounters() {
    // Animate each counter target
    this.animateValue(this.totalRequestsTarget, 0, this.parseNumber(this.totalRequestsTarget.textContent))
    this.animateValue(this.co2SavedTarget, 0, this.parseFloat(this.co2SavedTarget.textContent))
    this.animateValue(this.pdfDownloadsTarget, 0, this.parseNumber(this.pdfDownloadsTarget.textContent))
  }

  animateValue(element, start, end) {
    // Respect reduced motion preference
    if (window.matchMedia('(prefers-reduced-motion: reduce)').matches) {
      this.updateElement(element, end)
      return
    }

    const duration = this.durationValue
    const startTime = performance.now()
    const isFloat = !Number.isInteger(end)

    const animate = (currentTime) => {
      const elapsed = currentTime - startTime
      const progress = Math.min(elapsed / duration, 1)
      
      // Easing function for smooth animation
      const easeOutQuart = 1 - Math.pow(1 - progress, 4)
      const current = start + (end - start) * easeOutQuart

      this.updateElement(element, current, isFloat)

      if (progress < 1) {
        requestAnimationFrame(animate)
      }
    }

    requestAnimationFrame(animate)
  }

  updateElement(element, value, isFloat = false) {
    const originalContent = element.innerHTML
    const suffix = originalContent.includes('kg') ? '<span class="text-2xl">kg</span>' : ''
    
    if (isFloat) {
      element.innerHTML = value.toFixed(1) + suffix
    } else {
      element.innerHTML = this.formatNumber(Math.round(value)) + suffix
    }
  }

  parseNumber(text) {
    return parseInt(text.replace(/[^0-9]/g, ''), 10) || 0
  }

  parseFloat(text) {
    return parseFloat(text.replace(/[^0-9.]/g, '')) || 0
  }

  formatNumber(num) {
    return num.toLocaleString()
  }

  startAutoRefresh() {
    if (this.hasUrlValue && this.urlValue) {
      this.refreshTimer = setInterval(() => {
        this.fetchAndUpdate()
      }, this.refreshIntervalValue)
    }
  }

  stopAutoRefresh() {
    if (this.refreshTimer) {
      clearInterval(this.refreshTimer)
    }
  }

  async fetchAndUpdate() {
    try {
      const response = await fetch(this.urlValue, {
        headers: {
          'Accept': 'application/json'
        }
      })
      
      if (!response.ok) return
      
      const data = await response.json()
      
      // Update values without animation for refresh
      if (this.hasTotalRequestsTarget) {
        this.totalRequestsTarget.textContent = this.formatNumber(data.total_requests)
      }
      if (this.hasCo2SavedTarget) {
        this.co2SavedTarget.innerHTML = data.co2_saved_kg.toFixed(1) + '<span class="text-2xl">kg</span>'
      }
      if (this.hasPdfDownloadsTarget) {
        this.pdfDownloadsTarget.textContent = this.formatNumber(data.pdf_downloads)
      }
    } catch (error) {
      console.error('Failed to fetch statistics:', error)
    }
  }
}