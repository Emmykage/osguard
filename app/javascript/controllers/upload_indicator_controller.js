import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="upload-indicator"
export default class extends Controller {
  static targets = ['doc', 'display_name', 'display_title', "display_container"]
  connect() {
  }

  show(){
    const element = this.docTarget
    const fileName = element.files[0].name

    const nameDisplay = this.display_nameTarget
    const title = this.display_titleTarget
    title.textContent = fileName
    nameDisplay.textContent = fileName
    nameDisplay.classList.add('text-blue-600')


    const displayContainer = this.display_containerTarget
    displayContainer.classList.add('flex', 'gap-4')
    displayContainer.classList.remove('hidden')

  }
  close(){

    const displayContainer = this.display_containerTarget
    const nameDisplay = this.display_nameTarget
    nameDisplay.textContent = "PNG, JPG, GIF up to 10MB"
    displayContainer.classList.remove('flex')
    displayContainer.classList.add('hidden')

  }

 
}

