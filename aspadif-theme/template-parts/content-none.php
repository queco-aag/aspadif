<?php
/**
 * Template part for displaying a message when no posts are found
 *
 * @package ASPADIF
 * @since 1.0.0
 */
?>

<section class="no-results not-found">
    <header class="page-header">
        <h1 class="page-title"><?php esc_html_e('No se encontraron resultados', 'aspadif'); ?></h1>
    </header><!-- .page-header -->

    <div class="page-content">
        <?php
        if (is_home() && current_user_can('publish_posts')) :
            ?>
            <p>
                <?php
                printf(
                    wp_kses(
                        /* translators: 1: link to WP admin new post page. */
                        __('¿Listo para publicar tu primera entrada? <a href="%1$s">Empieza aquí</a>.', 'aspadif'),
                        array(
                            'a' => array(
                                'href' => array(),
                            ),
                        )
                    ),
                    esc_url(admin_url('post-new.php'))
                );
                ?>
            </p>
            <?php
        elseif (is_search()) :
            ?>
            <p><?php esc_html_e('Lo sentimos, pero no se encontraron resultados. Por favor, intenta de nuevo con diferentes palabras clave.', 'aspadif'); ?></p>
            <?php
            get_search_form();
        else :
            ?>
            <p><?php esc_html_e('Parece que no se pudo encontrar lo que estabas buscando. Tal vez la búsqueda puede ayudar.', 'aspadif'); ?></p>
            <?php
            get_search_form();
        endif;
        ?>
    </div><!-- .page-content -->
</section><!-- .no-results -->
