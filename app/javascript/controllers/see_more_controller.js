import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="see-more"
export default class extends Controller {
  static targets = ["textBody"]
  connect() {
  }
  toggleText(e){
     const svg = e.currentTarget.children[0]
 
    const textHeight = this.textBodyTarget
    if(textHeight.classList.contains("h-36")){
      textHeight.classList.remove("h-36")
      textHeight.classList.add("h-max")
      svg.classList.add("rotate-180")
    }else{
      textHeight.classList.add("h-36")
      textHeight.classList.remove("h-max")
      svg.classList.remove("rotate-180")
    }
    
  }
}
