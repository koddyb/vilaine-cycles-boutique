<?php
/**
 * Workshop page (slug "atelier"): hero, page content, then the workshop services.
 *
 * @package Vilaine_Cycles
 */

defined( 'ABSPATH' ) || exit;

$has_workshop_products = function_exists( 'wc_get_products' ) && wc_get_products(
	array(
		'status'   => 'publish',
		'limit'    => 1,
		'category' => array( 'atelier' ),
		'return'   => 'ids',
	)
);

get_header();
?>
<main id="primary" class="site-main">
	<?php
	while ( have_posts() ) :
		the_post();
		vilaine_cycles_page_hero(
			array(
				'eyebrow'  => __( 'L’atelier Vilaine Cycles', 'vilaine-cycles' ),
				'title'    => get_the_title(),
				'lead'     => has_excerpt() ? get_the_excerpt() : __( 'Révision, réglages ou réparation : notre équipe prépare votre vélo pour la route.', 'vilaine-cycles' ),
				'image_id' => vilaine_cycles_page_hero_image_id( 'atelier' ),
			)
		);
		?>
		<div class="section">
			<div class="container">
				<article <?php post_class(); ?>>
					<div class="page-content entry-content">
						<?php the_content(); ?>
					</div>
				</article>
			</div>
		</div>
	<?php endwhile; ?>

	<?php if ( $has_workshop_products ) : ?>
		<section class="section section--white shop-section" aria-labelledby="workshop-services-title">
			<div class="container">
				<div class="section-heading">
					<div>
						<p class="eyebrow"><?php esc_html_e( 'Forfaits atelier', 'vilaine-cycles' ); ?></p>
						<h2 id="workshop-services-title"><?php esc_html_e( 'Nos forfaits d’entretien.', 'vilaine-cycles' ); ?></h2>
					</div>
					<a class="button button--outline" href="<?php echo esc_url( vilaine_cycles_category_url( 'atelier' ) ); ?>"><?php esc_html_e( 'Tous les forfaits', 'vilaine-cycles' ); ?></a>
				</div>
				<?php echo do_shortcode( '[products limit="9" columns="3" category="atelier" orderby="price" order="ASC"]' ); ?>
			</div>
		</section>
	<?php endif; ?>
</main>
<?php
get_footer();
