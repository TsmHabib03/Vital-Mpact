export class ScrollReveal {
  constructor({ selector = '[data-reveal]', rootMargin = '0px 0px -10% 0px', threshold = 0.1 } = {}) {
    this.selector = selector;
    this.rootMargin = rootMargin;
    this.threshold = threshold;
    this.reduceMotion = window.matchMedia('(prefers-reduced-motion: reduce)').matches;
  }

  init() {
    const revealables = document.querySelectorAll(this.selector);
    if (!revealables.length) return this;

    if (this.reduceMotion || !('IntersectionObserver' in window)) {
      revealables.forEach((el) => el.classList.add('is-in'));
      return this;
    }

    const observer = new IntersectionObserver(
      (entries) => {
        for (const entry of entries) {
          if (entry.isIntersecting) {
            entry.target.classList.add('is-in');
            observer.unobserve(entry.target);
          }
        }
      },
      { rootMargin: this.rootMargin, threshold: this.threshold }
    );

    revealables.forEach((el) => observer.observe(el));
    return this;
  }
}
