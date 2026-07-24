import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="image-upload"
export default class extends Controller {
  static targets = ["file"]
  connect() {

  }

  async handleChange(e){
   
    const formData = new FormData()
    formData.append('preference[logo_url]', e.target.files[0] )
    const csrfToken = document.head.querySelector('meta[name="csrf-token"]').content;    
     await fetch(e.target.form.action, {
      method: 'PATCH',
      headers: {
        'X-CSRF-Token': csrfToken,
      },
      body: formData
    }).then(res => res.text())
    .then(data => {
      console.log(data)
      
    })
    window.location.reload();
  }
  
}
