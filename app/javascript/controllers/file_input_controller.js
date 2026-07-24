import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="file-input"
export default class extends Controller {
  static targets = ["name_view", "policy_file"]
  connect() {
   
  }

  close() {
    const displayBlock = this.name_viewTarget
    const element = this.policy_fileTarget
    const input = element.children[1]
  
    input.value = ""
    displayBlock.children[0].textContent = input.value
    displayBlock.style.display = "none"
   
  }

  display(){
    const element = this.policy_fileTarget
    const displayBlock = this.name_viewTarget

    const fileName = element.children[1].files[0].name
    displayBlock.children[0].textContent = fileName
    displayBlock.style.display = "flex"
  }
}
