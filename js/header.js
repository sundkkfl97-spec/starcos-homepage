const hamburger = document.querySelector('.hamburger');
const drawer = document.querySelector('.mobile-drawer');

if (hamburger && drawer) {
  hamburger.addEventListener('click', () => {
    const isOpen = hamburger.classList.toggle('open');
    hamburger.setAttribute('aria-expanded', isOpen);
    drawer.classList.toggle('open', isOpen);
  });

  // Close on nav link click
  drawer.querySelectorAll('a').forEach(a => {
    a.addEventListener('click', () => {
      hamburger.classList.remove('open');
      hamburger.setAttribute('aria-expanded', false);
      drawer.classList.remove('open');
    });
  });
}
