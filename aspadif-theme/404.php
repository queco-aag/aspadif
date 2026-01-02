<?php
/**
 * The template for displaying 404 pages (not found)
 *
 * @package ASPADIF
 * @since 1.0.0
 */

get_header();
?>

<main id="main" class="site-main">
    <div class="content-area">
        <section class="error-404 not-found">
            <header class="page-header">
                <h1 class="page-title"><?php esc_html_e('Oops! Página no encontrada', 'aspadif'); ?></h1>
            </header><!-- .page-header -->

            <div class="page-content">
                <p><?php esc_html_e('Parece que no se encuentra nada en esta ubicación. ¿Quizás probar una búsqueda?', 'aspadif'); ?></p>

                <?php get_search_form(); ?>

                <div class="widget widget_categories">
                    <h2 class="widget-title"><?php esc_html_e('Categorías', 'aspadif'); ?></h2>
                    <ul>
                        <?php
                        wp_list_categories(array(
                            'orderby'    => 'count',
                            'order'      => 'DESC',
                            'show_count' => 1,
                            'title_li'   => '',
                            'number'     => 10,
                        ));
                        ?>
                    </ul>
                </div><!-- .widget -->

                <div class="widget widget_recent_entries">
                    <h2 class="widget-title"><?php esc_html_e('Entradas recientes', 'aspadif'); ?></h2>
                    <ul>
                        <?php
                        wp_get_archives(array(
                            'type'  => 'postbypost',
                            'limit' => 10,
                        ));
                        ?>
                    </ul>
                </div><!-- .widget -->

                <div class="widget widget_tag_cloud">
                    <h2 class="widget-title"><?php esc_html_e('Etiquetas', 'aspadif'); ?></h2>
                    <?php wp_tag_cloud(); ?>
                </div><!-- .widget -->

            </div><!-- .page-content -->
        </section><!-- .error-404 -->
    </div>
</main>

<?php
get_footer();
