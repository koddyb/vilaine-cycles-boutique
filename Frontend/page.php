<?php
/**
 * Default page template.
 *
 * @package Vilaine_Cycles
 */

defined( 'ABSPATH' ) || exit;

get_header();
?>
<main id="primary" class="site-main">
	<div class="container">
		<?php
		while ( have_posts() ) :
			the_post();
			?>
			<article <?php post_class(); ?>>
				<header class="page-header">
					<p class="eyebrow"><?php esc_html_e( 'Vilaine Cycles · Rennes', 'vilaine-cycles' ); ?></p>
					<h1><?php the_title(); ?></h1>
				</header>
				<div class="page-content entry-content">
					<?php
					the_content();
					wp_link_pages(
						array(
							'before' => '<nav class="page-links">' . esc_html__( 'Pages :', 'vilaine-cycles' ),
							'after'  => '</nav>',
						)
					);
					?>
				</div>
			</article>
		<?php endwhile; ?>
	</div>
</main>
<?php
get_footer();
