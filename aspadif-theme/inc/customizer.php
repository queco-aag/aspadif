<?php
/**
 * ASPADIF Theme Customizer
 *
 * @package ASPADIF
 * @since 1.0.0
 */

/**
 * Add postMessage support for site title and description for the Theme Customizer.
 *
 * @param WP_Customize_Manager $wp_customize Theme Customizer object.
 */
function aspadif_customize_register($wp_customize) {
    $wp_customize->get_setting('blogname')->transport         = 'postMessage';
    $wp_customize->get_setting('blogdescription')->transport  = 'postMessage';
    $wp_customize->get_setting('header_textcolor')->transport = 'postMessage';

    if (isset($wp_customize->selective_refresh)) {
        $wp_customize->selective_refresh->add_partial(
            'blogname',
            array(
                'selector'        => '.site-title a',
                'render_callback' => 'aspadif_customize_partial_blogname',
            )
        );
        $wp_customize->selective_refresh->add_partial(
            'blogdescription',
            array(
                'selector'        => '.site-description',
                'render_callback' => 'aspadif_customize_partial_blogdescription',
            )
        );
    }

    // Add ASPADIF color settings
    $wp_customize->add_section('aspadif_colors', array(
        'title'    => __('Colores de ASPADIF', 'aspadif'),
        'priority' => 30,
    ));

    // Primary color
    $wp_customize->add_setting('aspadif_primary_color', array(
        'default'           => '#0066CC',
        'sanitize_callback' => 'sanitize_hex_color',
        'transport'         => 'postMessage',
    ));

    $wp_customize->add_control(new WP_Customize_Color_Control($wp_customize, 'aspadif_primary_color', array(
        'label'    => __('Color primario', 'aspadif'),
        'section'  => 'aspadif_colors',
        'settings' => 'aspadif_primary_color',
    )));

    // Secondary color
    $wp_customize->add_setting('aspadif_secondary_color', array(
        'default'           => '#FF6B35',
        'sanitize_callback' => 'sanitize_hex_color',
        'transport'         => 'postMessage',
    ));

    $wp_customize->add_control(new WP_Customize_Color_Control($wp_customize, 'aspadif_secondary_color', array(
        'label'    => __('Color secundario', 'aspadif'),
        'section'  => 'aspadif_colors',
        'settings' => 'aspadif_secondary_color',
    )));
}
add_action('customize_register', 'aspadif_customize_register');

/**
 * Render the site title for the selective refresh partial.
 *
 * @return void
 */
function aspadif_customize_partial_blogname() {
    bloginfo('name');
}

/**
 * Render the site tagline for the selective refresh partial.
 *
 * @return void
 */
function aspadif_customize_partial_blogdescription() {
    bloginfo('description');
}

/**
 * Binds JS handlers to make Theme Customizer preview reload changes asynchronously.
 */
function aspadif_customize_preview_js() {
    wp_enqueue_script('aspadif-customizer', get_template_directory_uri() . '/js/customizer.js', array('customize-preview'), '1.0.0', true);
}
add_action('customize_preview_init', 'aspadif_customize_preview_js');
