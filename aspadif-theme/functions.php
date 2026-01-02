<?php
/**
 * ASPADIF Theme Functions
 *
 * @package ASPADIF
 * @since 1.0.0
 */

if (!defined('ABSPATH')) {
    exit; // Exit if accessed directly
}

/**
 * Theme Setup
 */
function aspadif_setup() {
    // Make theme available for translation
    load_theme_textdomain('aspadif', get_template_directory() . '/languages');

    // Add default posts and comments RSS feed links to head
    add_theme_support('automatic-feed-links');

    // Let WordPress manage the document title
    add_theme_support('title-tag');

    // Enable support for Post Thumbnails
    add_theme_support('post-thumbnails');
    set_post_thumbnail_size(1200, 630, true);

    // Add additional image sizes
    add_image_size('aspadif-featured', 800, 450, true);
    add_image_size('aspadif-thumbnail', 400, 300, true);

    // Register navigation menus
    register_nav_menus(array(
        'primary' => __('Primary Menu', 'aspadif'),
        'footer'  => __('Footer Menu', 'aspadif'),
    ));

    // Switch default core markup to output valid HTML5
    add_theme_support('html5', array(
        'search-form',
        'comment-form',
        'comment-list',
        'gallery',
        'caption',
        'style',
        'script',
    ));

    // Add theme support for selective refresh for widgets
    add_theme_support('customize-selective-refresh-widgets');

    // Add support for custom logo
    add_theme_support('custom-logo', array(
        'height'      => 100,
        'width'       => 400,
        'flex-height' => true,
        'flex-width'  => true,
    ));

    // Add support for custom header
    add_theme_support('custom-header', array(
        'default-image'      => '',
        'width'              => 1920,
        'height'             => 400,
        'flex-height'        => true,
        'flex-width'         => true,
        'header-text'        => true,
        'default-text-color' => '333333',
    ));

    // Add support for custom background
    add_theme_support('custom-background', array(
        'default-color' => 'ffffff',
    ));

    // Add support for editor styles
    add_theme_support('editor-styles');
    add_editor_style('editor-style.css');

    // Add support for responsive embeds
    add_theme_support('responsive-embeds');

    // Add support for full and wide align images
    add_theme_support('align-wide');
}
add_action('after_setup_theme', 'aspadif_setup');

/**
 * Set the content width
 */
function aspadif_content_width() {
    $GLOBALS['content_width'] = apply_filters('aspadif_content_width', 1200);
}
add_action('after_setup_theme', 'aspadif_content_width', 0);

/**
 * Register widget areas
 */
function aspadif_widgets_init() {
    register_sidebar(array(
        'name'          => __('Sidebar', 'aspadif'),
        'id'            => 'sidebar-1',
        'description'   => __('Add widgets here to appear in your sidebar.', 'aspadif'),
        'before_widget' => '<section id="%1$s" class="widget %2$s">',
        'after_widget'  => '</section>',
        'before_title'  => '<h2 class="widget-title">',
        'after_title'   => '</h2>',
    ));

    register_sidebar(array(
        'name'          => __('Footer 1', 'aspadif'),
        'id'            => 'footer-1',
        'description'   => __('Add widgets here to appear in your footer.', 'aspadif'),
        'before_widget' => '<section id="%1$s" class="widget %2$s">',
        'after_widget'  => '</section>',
        'before_title'  => '<h2 class="widget-title">',
        'after_title'   => '</h2>',
    ));

    register_sidebar(array(
        'name'          => __('Footer 2', 'aspadif'),
        'id'            => 'footer-2',
        'description'   => __('Add widgets here to appear in your footer.', 'aspadif'),
        'before_widget' => '<section id="%1$s" class="widget %2$s">',
        'after_widget'  => '</section>',
        'before_title'  => '<h2 class="widget-title">',
        'after_title'   => '</h2>',
    ));

    register_sidebar(array(
        'name'          => __('Footer 3', 'aspadif'),
        'id'            => 'footer-3',
        'description'   => __('Add widgets here to appear in your footer.', 'aspadif'),
        'before_widget' => '<section id="%1$s" class="widget %2$s">',
        'after_widget'  => '</section>',
        'before_title'  => '<h2 class="widget-title">',
        'after_title'   => '</h2>',
    ));
}
add_action('widgets_init', 'aspadif_widgets_init');

/**
 * Enqueue scripts and styles
 */
function aspadif_scripts() {
    // Enqueue main stylesheet
    wp_enqueue_style('aspadif-style', get_stylesheet_uri(), array(), '1.0.0');

    // Enqueue navigation script
    wp_enqueue_script('aspadif-navigation', get_template_directory_uri() . '/js/navigation.js', array(), '1.0.0', true);

    // Enqueue comment reply script
    if (is_singular() && comments_open() && get_option('thread_comments')) {
        wp_enqueue_script('comment-reply');
    }
}
add_action('wp_enqueue_scripts', 'aspadif_scripts');

/**
 * Custom excerpt length
 */
function aspadif_excerpt_length($length) {
    return 30;
}
add_filter('excerpt_length', 'aspadif_excerpt_length');

/**
 * Custom excerpt more
 */
function aspadif_excerpt_more($more) {
    return '... <a class="more-link" href="' . get_permalink() . '">' . __('Leer más', 'aspadif') . '</a>';
}
add_filter('excerpt_more', 'aspadif_excerpt_more');

/**
 * Add custom body classes
 */
function aspadif_body_classes($classes) {
    // Adds a class if there's a custom header image
    if (get_header_image()) {
        $classes[] = 'has-header-image';
    }

    // Adds a class if there's a custom logo
    if (has_custom_logo()) {
        $classes[] = 'has-custom-logo';
    }

    // Adds a class if no sidebar is present
    if (!is_active_sidebar('sidebar-1')) {
        $classes[] = 'no-sidebar';
    }

    return $classes;
}
add_filter('body_class', 'aspadif_body_classes');

/**
 * Implement custom header feature
 */
require get_template_directory() . '/inc/custom-header.php';

/**
 * Custom template tags
 */
require get_template_directory() . '/inc/template-tags.php';

/**
 * Functions which enhance the theme by hooking into WordPress
 */
require get_template_directory() . '/inc/template-functions.php';

/**
 * Customizer additions
 */
require get_template_directory() . '/inc/customizer.php';

/**
 * Add accessibility skip link
 */
function aspadif_skip_link() {
    echo '<a class="skip-link screen-reader-text" href="#main">' . __('Saltar al contenido', 'aspadif') . '</a>';
}
add_action('wp_body_open', 'aspadif_skip_link', 5);

/**
 * Register custom post types for ASPADIF
 */
function aspadif_custom_post_types() {
    // Activities custom post type
    register_post_type('actividad', array(
        'labels' => array(
            'name'               => __('Actividades', 'aspadif'),
            'singular_name'      => __('Actividad', 'aspadif'),
            'add_new'            => __('Añadir nueva', 'aspadif'),
            'add_new_item'       => __('Añadir nueva actividad', 'aspadif'),
            'edit_item'          => __('Editar actividad', 'aspadif'),
            'new_item'           => __('Nueva actividad', 'aspadif'),
            'view_item'          => __('Ver actividad', 'aspadif'),
            'search_items'       => __('Buscar actividades', 'aspadif'),
            'not_found'          => __('No se encontraron actividades', 'aspadif'),
            'not_found_in_trash' => __('No se encontraron actividades en la papelera', 'aspadif'),
        ),
        'public'       => true,
        'has_archive'  => true,
        'show_in_rest' => true,
        'supports'     => array('title', 'editor', 'thumbnail', 'excerpt', 'comments'),
        'menu_icon'    => 'dashicons-games',
        'rewrite'      => array('slug' => 'actividades'),
    ));

    // Team members custom post type
    register_post_type('equipo', array(
        'labels' => array(
            'name'               => __('Equipo', 'aspadif'),
            'singular_name'      => __('Miembro del equipo', 'aspadif'),
            'add_new'            => __('Añadir nuevo', 'aspadif'),
            'add_new_item'       => __('Añadir nuevo miembro', 'aspadif'),
            'edit_item'          => __('Editar miembro', 'aspadif'),
            'new_item'           => __('Nuevo miembro', 'aspadif'),
            'view_item'          => __('Ver miembro', 'aspadif'),
            'search_items'       => __('Buscar miembros', 'aspadif'),
            'not_found'          => __('No se encontraron miembros', 'aspadif'),
            'not_found_in_trash' => __('No se encontraron miembros en la papelera', 'aspadif'),
        ),
        'public'       => true,
        'has_archive'  => true,
        'show_in_rest' => true,
        'supports'     => array('title', 'editor', 'thumbnail'),
        'menu_icon'    => 'dashicons-groups',
        'rewrite'      => array('slug' => 'equipo'),
    ));

    // Success stories custom post type
    register_post_type('historia', array(
        'labels' => array(
            'name'               => __('Historias de éxito', 'aspadif'),
            'singular_name'      => __('Historia', 'aspadif'),
            'add_new'            => __('Añadir nueva', 'aspadif'),
            'add_new_item'       => __('Añadir nueva historia', 'aspadif'),
            'edit_item'          => __('Editar historia', 'aspadif'),
            'new_item'           => __('Nueva historia', 'aspadif'),
            'view_item'          => __('Ver historia', 'aspadif'),
            'search_items'       => __('Buscar historias', 'aspadif'),
            'not_found'          => __('No se encontraron historias', 'aspadif'),
            'not_found_in_trash' => __('No se encontraron historias en la papelera', 'aspadif'),
        ),
        'public'       => true,
        'has_archive'  => true,
        'show_in_rest' => true,
        'supports'     => array('title', 'editor', 'thumbnail', 'excerpt'),
        'menu_icon'    => 'dashicons-heart',
        'rewrite'      => array('slug' => 'historias'),
    ));
}
add_action('init', 'aspadif_custom_post_types');

/**
 * Security: Remove WordPress version from head
 */
remove_action('wp_head', 'wp_generator');

/**
 * Improve accessibility: Add language attribute
 */
function aspadif_language_attributes($output) {
    return $output . ' lang="' . get_bloginfo('language') . '"';
}
add_filter('language_attributes', 'aspadif_language_attributes');
