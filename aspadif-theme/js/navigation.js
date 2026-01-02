/**
 * Navigation JavaScript
 * 
 * Handles toggling the navigation menu for small screens.
 */
(function() {
    'use strict';

    const siteNavigation = document.getElementById('site-navigation');
    
    // Return early if navigation doesn't exist
    if (!siteNavigation) {
        return;
    }

    const button = siteNavigation.querySelector('.menu-toggle');
    
    // Return early if button doesn't exist
    if (!button) {
        return;
    }

    const menu = siteNavigation.querySelector('ul');

    // Return early if menu doesn't exist
    if (!menu) {
        button.style.display = 'none';
        return;
    }

    // Toggle visibility
    if (!menu.classList.contains('nav-menu')) {
        menu.classList.add('nav-menu');
    }

    // Toggle button click
    button.addEventListener('click', function() {
        siteNavigation.classList.toggle('toggled');
        
        if (button.getAttribute('aria-expanded') === 'true') {
            button.setAttribute('aria-expanded', 'false');
        } else {
            button.setAttribute('aria-expanded', 'true');
        }
    });

    // Close menu when clicking outside
    document.addEventListener('click', function(event) {
        const isClickInside = siteNavigation.contains(event.target);
        
        if (!isClickInside && siteNavigation.classList.contains('toggled')) {
            siteNavigation.classList.remove('toggled');
            button.setAttribute('aria-expanded', 'false');
        }
    });

    // Handle escape key
    document.addEventListener('keydown', function(event) {
        if (event.key === 'Escape' && siteNavigation.classList.contains('toggled')) {
            siteNavigation.classList.remove('toggled');
            button.setAttribute('aria-expanded', 'false');
            button.focus();
        }
    });

    // Remove the .toggled class and set aria-expanded to false when the menu is wider than 768px
    window.addEventListener('resize', function() {
        if (window.innerWidth > 768) {
            siteNavigation.classList.remove('toggled');
            button.setAttribute('aria-expanded', 'false');
        }
    });
})();
