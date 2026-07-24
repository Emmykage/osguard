import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="group-option"
export default class extends Controller {
  static targets = ["options"]
  connect() {
  }
  getOptions = () => {

    const element = this.optionsTarget
    if(element.classList.contains("block")){
      element.classList.remove("block")
      element.classList.add("hidden")


    }else{
      element.classList.remove("hidden")
      element.classList.add("block")
    }
  }
}
