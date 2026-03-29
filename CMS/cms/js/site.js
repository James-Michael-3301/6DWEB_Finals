document.body.classList.add('js');
var toggle    = document.querySelector('#toggle-navigation');
var menu      = document.querySelector('#menu');
var menuItems = document.querySelectorAll('#menu li a');

document.addEventListener('DOMContentLoaded', () => {
    const menuButton = document.getElementById('toggle-navigation');
    const navMenu = document.querySelector('nav');

    if (menuButton && navMenu) {
      menuButton.addEventListener('click', () => {
        navMenu.classList.toggle('open');
        
        const isOpen = navMenu.classList.contains('open');
        menuButton.setAttribute('aria-expanded', isOpen);
      });
    }
  });

document.getElementById('toggle-navigation').addEventListener('click', function() {
    const nav = document.querySelector('header nav');
    nav.classList.toggle('open');
});