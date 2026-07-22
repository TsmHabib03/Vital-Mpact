import { NavController } from './components/NavController.js';
import { ScrollReveal } from './components/ScrollReveal.js';
import { LazyMap } from './components/LazyMap.js';

class App {
  constructor() {
    this.components = [
      new NavController(),
      new ScrollReveal(),
      new LazyMap(),
    ];
  }

  init() {
    document.documentElement.classList.add('js');
    this.components.forEach((component) => component.init());

    const yearEl = document.querySelector('[data-year]');
    if (yearEl) yearEl.textContent = String(new Date().getFullYear());
  }
}

new App().init();
