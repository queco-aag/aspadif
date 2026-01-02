<?php
/**
 * The template for displaying search results pages
 *
 * @package ASPADIF
 * @since 1.0.0
 */

get_header();
?>

<main id="main" class="site-main">
    <div class="content-area">
        <?php if (have_posts()) : ?>

            <header class="page-header">
                <h1 class="page-title">
                    <?php
                    /* translators: %s: search query. */
                    printf(esc_html__('Resultados de búsqueda para: %s', 'aspadif'), '<span>' . get_search_query() . '</span>');
                    ?>
                </h1>
            </header><!-- .page-header -->

            <?php
            while (have_posts()) :
                the_post();
                get_template_part('template-parts/content', 'search');
            endwhile;

            the_posts_navigation(array(
                'prev_text' => __('&larr; Resultados anteriores', 'aspadif'),
                'next_text' => __('Más resultados &rarr;', 'aspadif'),
            ));

        else :
            get_template_part('template-parts/content', 'none');
        endif;
        ?>
    </div>

    <?php get_sidebar(); ?>
</main>

<?php
get_footer();
