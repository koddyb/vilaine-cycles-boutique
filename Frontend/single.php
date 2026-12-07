<?php
/**
 * Single post template.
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
					<p class="eyebrow"><?php esc_html_e( 'Conseils Vilaine Cycles', 'vilaine-cycles' ); ?></p>
					<h1><?php the_title(); ?></h1>
					<p class="entry-meta"><?php echo esc_html( get_the_date() ); ?></p>
				</header>
				<div class="page-content entry-content">
					<?php
					if ( has_post_thumbnail() ) {
						the_post_thumbnail( 'large' );
					}
					the_content();
					?>
				</div>
			</article>
		<?php endwhile; ?>
	</div>
</main>
<?php
get_footer();
