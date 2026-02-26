import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="preview"
export default class extends Controller {
  static values = {
    html: String,
    css: String
  }

  connect() {
    console.log(this.htmlValue);
    console.log(this.cssValue);

     const doc = this.element.contentDocument || this.element.contentWindow.document;
     doc.open();
     doc.write(`
       <html>
         <head>
         <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"rel="stylesheet">
           <style>
             ${this.cssValue}
           </style>
         </head>
         <body>
            <div class="d-flex justify-content-center align-items-center h-100 w-100">
              ${this.htmlValue}
            </div>
            <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
         </body>
       </html>
     `);
     doc.close();
  }
}
