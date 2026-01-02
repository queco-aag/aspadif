<?php
/**
 * The template for displaying all single posts
 *
 * @package ASPADIF
 * @since 1.0.0
 */

get_header();
?>

<main id="main" class="site-main">
    <div class="content-area">
        <?php
        while (have_posts()) :
            the_post();

            get_template_part('template-parts/content', get_post_type());

            // Post navigation
            the_post_navigation(array(
                'prev_text' => '<span class="nav-subtitle">' . esc_html__('Anterior:', 'aspadif') . '</span> <span class="nav-title">%title</span>',
                'next_text' => '<span class="nav-subtitle">' . esc_html__('Siguiente:', 'aspadif') . '</span> <span class="nav-title">%title</span>',
            ));

            // If comments are open or we have at least one comment, load up the comment template.
            if (comments_open() || get_comments_number()) :
                comments_template();
            endif;

        endwhile;
        ?>
    </div>

    <?php get_sidebar(); ?>
</main>

<?php
get_footer();
