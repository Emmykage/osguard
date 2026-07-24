import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="file-upload"
export default class extends Controller {
  static targets = ["uploadSection"]

  connect() {
  }

  toggleUpload(event) {
    console.log(event.target.value);
    const selection = event.target.value;
    if (selection === 'document') {
      this.uploadSectionTarget.classList.remove('hidden');
    } else {
      this.uploadSectionTarget.classList.add('hidden');
    }
  }
}
