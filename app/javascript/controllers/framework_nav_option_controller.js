import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="framework-nav-option"
export default class extends Controller {
  static targets = ["view", "control", "test"]
  connect() {
  }
  slideleft(){
    console.log("first")
    const element = this.viewTarget 
    const control = this.controlTarget
    const test = this.testTarget

    control.classList.remove('text-sky-800', 'after:absolute', 'after:h-slim', 'after:w-full', 'after:left-0', 'after:bottom-0', 'after:bg-gray-900')
    test.classList.add('text-sky-800', 'after:absolute', 'after:h-slim', 'after:w-full', 'after:left-0', 'after:bottom-0', 'after:bg-gray-900')
    
    element.classList.remove("left-0")
    element.classList.add('right-full')


  }
  slideright (){
    console.log("second")
    const element = this.viewTarget 
    const control = this.controlTarget
    const test = this.testTarget

    control.classList.add('text-sky-800', 'after:absolute', 'after:h-slim', 'after:w-full', 'after:left-0', 'after:bottom-0', 'after:bg-gray-900')
    test.classList.remove('text-sky-800', 'after:absolute', 'after:h-slim', 'after:w-full', 'after:left-0', 'after:bottom-0', 'after:bg-gray-900')
    element.classList.remove("right-full")
    element.classList.add('left-0')

  }
}
