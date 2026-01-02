<?php
/**
 * The template for displaying all pages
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

            get_template_part('template-parts/content', 'page');

            // If comments are open or we have at least one comment, load up the comment template.
            if (comments_open() || get_comments_number()) :
                comments_template();
            endif;

        endwhile;
        ?>
    </div>

    <?php
    // Show sidebar on pages unless it's a full-width template
    if (!is_page_template('templates/full-width.php')) {
        get_sidebar();
    }
    ?>
</main>

<?php
get_footer();
