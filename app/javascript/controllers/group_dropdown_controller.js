import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="group-dropdown"
export default class extends Controller {
  static targets = ["content"]
  connect() {
  }

  toggle(){
    this.contentTarget.classList.toggle("hidden")
  }
}
