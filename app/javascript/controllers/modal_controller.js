import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
    static targets = ["modal"];

    connect() {
        this.dialog = this.modalTarget;
        this.openModal();
        this.dialog.addEventListener('click', (e) =>  this.backdropClick(e));
    }

    openModal() {   
        this.dialog.showModal();
        document.body.classList.add("overflow-hidden")
    }

    closeModal(e) {  
        this.dialog.close();
        const content = document.getElementById("modal")
        content.removeAttribute("src")
        content.innerHTML = ""
        //document.body.classList.remove('overflow-hidden')

    }
    
    backdropClick(event) {
        if (event.target === this.dialog) {
            this.closeModal();
        }
    }

    enableBodyScroll() {
        document.body.classList.remove('overflow-hidden')
      }

}
