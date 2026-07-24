import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="user-view-nav"
export default class extends Controller {
  static targets = ["view", "task", "device", "checklist"]
  connect() {
    this.updateNav()
  }

  updateNav(){
    const task = this.taskTarget

    const element =this.element
    
  }
  slidemiddle(){
    const element = this.viewTarget
    const task = this.taskTarget
    const device = this.deviceTarget
    const checklist = this.checklistTarget

    checklist.classList.remove('text-sky-800', 'after:absolute', 'after:h-slim', 'after:w-full', 'after:left-0', 'after:bottom-0', 'after:bg-sky-900')
    task.classList.remove('text-sky-800', 'after:absolute', 'after:h-slim', 'after:w-full', 'after:left-0', 'after:bottom-0', 'after:bg-sky-900')
    device.classList.add('text-sky-800', 'after:absolute', 'after:h-slim', 'after:w-full', 'after:left-0', 'after:bottom-0', 'after:bg-sky-900')
    element.classList.remove("left-0")
    element.classList.remove("right-custom")
    element.classList.add("right-full")
  }
  slideleft(){
    const element = this.viewTarget
    const task = this.taskTarget
    const device = this.deviceTarget
    const checklist = this.checklistTarget

    checklist.classList.remove('text-sky-800', 'after:absolute', 'after:h-slim', 'after:w-full', 'after:left-0', 'after:bottom-0', 'after:bg-sky-900')
    device.classList.remove('text-sky-800', 'after:absolute', 'after:h-slim', 'after:w-full', 'after:left-0', 'after:bottom-0', 'after:bg-sky-900')
    task.classList.add('text-sky-800', 'after:absolute', 'after:h-slim', 'after:w-full', 'after:left-0', 'after:bottom-0', 'after:bg-sky-900')
    element.classList.remove("right-full")
    element.classList.remove("right-custom")
    element.classList.add("left-0")
  }
  slideright(){

    const element = this.viewTarget
    const task = this.taskTarget
    const device = this.deviceTarget
    const checklist = this.checklistTarget

    task.classList.remove('text-sky-800', 'after:absolute', 'after:h-slim', 'after:w-full', 'after:lblueeft-0', 'after:bottom-0', 'after:bg-sky-900')
    device.classList.remove('text-sky-800', 'after:absolute', 'after:h-slim', 'after:w-full', 'after:left-0', 'after:bottom-0', 'after:bg-blue-900')
    checklist.classList.add('text-sky-800', 'after:absolute', 'after:h-slim', 'after:w-full', 'after:left-0', 'after:bottom-0', 'after:bg-blue-900')
    element.classList.remove("right-full")
    element.classList.add("right-custom")

  }
}
