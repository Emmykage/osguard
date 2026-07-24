import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="scope-toggle"
export default class extends Controller {
  static targets = ["label"];

  connect() {
  }


  toggle() {
   
      const isChecked = this.element.firstElementChild.checked;

      if( isChecked){

        this.labelTarget.innerText = "Show N/A Requirements"
        this.labelTarget.classList.add("text-gray-500")
        this.labelTarget.classList.remove("text-red-500")
      }else{
      
        this.labelTarget.innerText = "Hide N/A Requirements"
        this.labelTarget.classList.add("text-red-500");
        this.labelTarget.classList.remove("text-gray-500")

      }

  }
}
