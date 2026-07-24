import { Controller } from "@hotwired/stimulus";

export default class extends Controller {
    connect() {
        this.show();
        this.hideAfterTimeout();
    }

    show() {
        setTimeout(() => {
            this.element.classList.remove("translate-y-2", "opacity-0", "sm:translate-y-0", "sm:translate-x-2");
            this.element.classList.add("transform", "ease-out", "duration-300", "transition", "translate-y-0", "opacity-100", "sm:translate-x-0");
        }, 300);
    }

    hide() {
      this.element.classList.remove("opacity-100", "transform", "translate-y-0");
      this.element.classList.add("translate-y-1", "transform", "transition", "ease-in", "duration-500", "opacity-0", "z-[-1]");
      this.element.addEventListener("transitionend", () => {
        this.element.remove();
      });
    }

    hideAfterTimeout() {
      setTimeout(() => {
        this.hide();
      }, 5000);
    }
}