import { Controller } from "@hotwired/stimulus";
import confetti from "canvas-confetti";

// Connects to data-controller="teste"
export default class extends Controller {
  connect() {
    console.log("Isso é um JS executado em todas as páginas");
  }

  celebrate() {
    confetti();
  }

  reset() {
    confetti.reset();
  }
}
