<?php
/**
 * The main template file
 *
 * @package ASPADIF
 * @since 1.0.0
 */

get_header();
?>

<main id="main" class="site-main">
    <div class="content-area">
        <?php
        if (have_posts()) :
            
            // Check if this is the blog home page
            if (is_home() && !is_front_page()) :
                ?>
                <header class="page-header">
                    <h1 class="page-title"><?php single_post_title(); ?></h1>
                </header>
                <?php
            endif;

            // Load posts loop
            while (have_posts()) :
                the_post();
                
                /*
                 * Include the Post-Type-specific template for the content.
                 * If you want to override this in a child theme, then include a file
                 * called content-___.php (where ___ is the Post Type name) and that will be used instead.
                 */
                get_template_part('template-parts/content', get_post_type());

            endwhile;

            // Navigation between pages
            the_posts_navigation(array(
                'prev_text' => __('&larr; Entradas anteriores', 'aspadif'),
                'next_text' => __('Entradas siguientes &rarr;', 'aspadif'),
            ));

        else :
            
            // If no content, include the "No posts found" template
            get_template_part('template-parts/content', 'none');

        endif;
        ?>
    </div>

    <?php get_sidebar(); ?>
</main>

<?php
get_footer();
