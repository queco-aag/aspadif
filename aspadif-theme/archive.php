<?php
/**
 * The template for displaying archive pages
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
                <?php
                the_archive_title('<h1 class="page-title">', '</h1>');
                the_archive_description('<div class="archive-description">', '</div>');
                ?>
            </header><!-- .page-header -->

            <?php
            while (have_posts()) :
                the_post();
                get_template_part('template-parts/content', get_post_type());
            endwhile;

            the_posts_navigation(array(
                'prev_text' => __('&larr; Entradas anteriores', 'aspadif'),
                'next_text' => __('Entradas siguientes &rarr;', 'aspadif'),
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
