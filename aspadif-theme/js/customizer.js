/**
 * File customizer.js.
 *
 * Theme Customizer enhancements for a better user experience.
 */
(function($) {
    'use strict';

    // Site title and description.
    wp.customize('blogname', function(value) {
        value.bind(function(to) {
            $('.site-title a').text(to);
        });
    });

    wp.customize('blogdescription', function(value) {
        value.bind(function(to) {
            $('.site-description').text(to);
        });
    });

    // Header text color.
    wp.customize('header_textcolor', function(value) {
        value.bind(function(to) {
            if ('blank' === to) {
                $('.site-title, .site-description').css({
                    clip: 'rect(1px, 1px, 1px, 1px)',
                    position: 'absolute'
                });
            } else {
                $('.site-title, .site-description').css({
                    clip: 'auto',
                    position: 'relative'
                });
                $('.site-title a, .site-description').css({
                    color: to
                });
            }
        });
    });

    // Primary color
    wp.customize('aspadif_primary_color', function(value) {
        value.bind(function(to) {
            $('body').get(0).style.setProperty('--color-primary', to);
        });
    });

    // Secondary color
    wp.customize('aspadif_secondary_color', function(value) {
        value.bind(function(to) {
            $('body').get(0).style.setProperty('--color-secondary', to);
        });
    });
})(jQuery);
