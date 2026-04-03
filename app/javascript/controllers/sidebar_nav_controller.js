import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  connect() {
    requestAnimationFrame(() => this.revealActiveLink())
  }

  revealActiveLink() {
    const activeLink = this.element.querySelector('[aria-current="page"]')
    if (!activeLink) return

    activeLink.scrollIntoView({ block: "nearest", inline: "nearest" })
  }
}
