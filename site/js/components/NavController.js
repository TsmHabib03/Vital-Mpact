export class NavController {
  constructor({ headerSelector = '.site-header', toggleSelector = '.nav-toggle', menuId = 'nav-menu', scrollThreshold = 24 } = {}) {
    this.header = document.querySelector(headerSelector);
    this.toggle = document.querySelector(toggleSelector);
    this.menu = document.getElementById(menuId);
    this.scrollThreshold = scrollThreshold;
    this.isOpen = false;

    this.handleScroll = this.handleScroll.bind(this);
    this.handleToggleClick = this.handleToggleClick.bind(this);
    this.handleMenuClick = this.handleMenuClick.bind(this);
    this.handleKeydown = this.handleKeydown.bind(this);
  }

  init() {
    if (!this.header || !this.toggle || !this.menu) return this;

    this.handleScroll();
    window.addEventListener('scroll', this.handleScroll, { passive: true });
    this.toggle.addEventListener('click', this.handleToggleClick);
    this.menu.addEventListener('click', this.handleMenuClick);
    document.addEventListener('keydown', this.handleKeydown);
    return this;
  }

  handleScroll() {
    this.header.classList.toggle('is-scrolled', window.scrollY > this.scrollThreshold);
  }

  setMenu(open) {
    this.isOpen = open;
    document.body.classList.toggle('menu-open', open);
    this.toggle.setAttribute('aria-expanded', String(open));
  }

  handleToggleClick() {
    this.setMenu(!this.isOpen);
  }

  handleMenuClick(event) {
    if (event.target.closest('a')) this.setMenu(false);
  }

  handleKeydown(event) {
    if (event.key === 'Escape' && this.isOpen) {
      this.setMenu(false);
      this.toggle.focus();
    }
  }
}
