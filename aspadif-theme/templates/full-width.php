<?php
/**
 * Template Name: Ancho completo
 * Template Post Type: page
 *
 * @package ASPADIF
 * @since 1.0.0
 */

get_header();
?>

<main id="main" class="site-main full-width">
    <div class="content-area" style="max-width: 100%;">
        <?php
        while (have_posts()) :
            the_post();
            get_template_part('template-parts/content', 'page');

            if (comments_open() || get_comments_number()) :
                comments_template();
            endif;
        endwhile;
        ?>
    </div>
</main>

<?php
get_footer();
