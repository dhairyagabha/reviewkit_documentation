import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["button", "status"]
  static values = { text: String }

  connect() {
    this.defaultButtonLabel = this.hasButtonTarget ? this.buttonTarget.textContent : "Copy"
  }

  async copy(event) {
    event.preventDefault()

    try {
      await navigator.clipboard.writeText(this.textValue)
      this.flash("Copied")
    } catch (_error) {
      this.fallbackCopy()
      this.flash("Copied")
    }
  }

  flash(label) {
    if (this.hasButtonTarget) this.buttonTarget.textContent = label
    if (this.hasStatusTarget) this.statusTarget.textContent = label
    clearTimeout(this.timeout)
    this.timeout = setTimeout(() => {
      if (this.hasButtonTarget) this.buttonTarget.textContent = this.defaultButtonLabel
      if (this.hasStatusTarget) this.statusTarget.textContent = ""
    }, 1800)
  }

  disconnect() {
    clearTimeout(this.timeout)
  }

  fallbackCopy() {
    const input = document.createElement("textarea")
    input.value = this.textValue
    input.setAttribute("readonly", "readonly")
    input.style.position = "absolute"
    input.style.left = "-9999px"
    document.body.appendChild(input)
    input.select()
    document.execCommand("copy")
    document.body.removeChild(input)
  }
}
