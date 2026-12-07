<?php
/**
 * Posts and fallback template.
 *
 * @package Vilaine_Cycles
 */

defined( 'ABSPATH' ) || exit;

get_header();
?>
<main id="primary" class="site-main">
	<div class="container page-header">
		<p class="eyebrow"><?php esc_html_e( 'Vilaine Cycles · Rennes', 'vilaine-cycles' ); ?></p>
		<h1><?php echo esc_html( is_home() ? __( 'Les nouvelles du magasin', 'vilaine-cycles' ) : get_bloginfo( 'name' ) ); ?></h1>
		<?php if ( is_home() ) : ?>
			<div class="post-list">
				<?php
				while ( have_posts() ) :
					the_post();
					?>
					<article <?php post_class( 'post-card' ); ?>>
						<p class="entry-meta"><?php echo esc_html( get_the_date() ); ?></p>
						<h2><a href="<?php the_permalink(); ?>"><?php the_title(); ?></a></h2>
						<?php the_excerpt(); ?>
					</article>
				<?php endwhile; ?>
				<?php the_posts_navigation(); ?>
			</div>
		<?php elseif ( have_posts() ) : ?>
			<div class="post-list">
				<?php
				while ( have_posts() ) :
					the_post();
					?>
					<article <?php post_class( 'post-card' ); ?>>
						<h2><a href="<?php the_permalink(); ?>"><?php the_title(); ?></a></h2>
						<?php the_excerpt(); ?>
					</article>
				<?php endwhile; ?>
			</div>
		<?php else : ?>
			<p><?php esc_html_e( 'Aucun contenu à afficher pour le moment.', 'vilaine-cycles' ); ?></p>
		<?php endif; ?>
	</div>
</main>
<?php
get_footer();
