import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="slider"
export default class extends Controller {
  connect(){
    this.open()
    this.element.addEventListener("close", this.enableBodyScroll.bind(this))
  }

  open() {
    setTimeout(() => {
        this.element.classList.remove("translate-y-1", "opacity-0", "sm:translate-y-0", "sm:translate-x-2");
        this.element.classList.add("transform", "ease-in", "duration-75", "transition", "translate-x-1", "opacity-100", "sm:translate-x-0");
    }, 300);
    document.body.classList.add("overflow-hidden")  

  }

  close(event){
    event.preventDefault();
    const modal = document.getElementById("slider")
    modal.innerHTML = ""
  }

  clickedOutside(event){
    if (event.target === this.element){
      this.close()
    }
  }

  enableBodyScroll() {
    document.body.classList.remove('overflow-hidden')
  }


}
