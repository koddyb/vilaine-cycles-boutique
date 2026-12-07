<?php
/**
 * Store page (slug "le-magasin"): hero, page content, then a map link.
 *
 * @package Vilaine_Cycles
 */

defined( 'ABSPATH' ) || exit;

$map_url = 'https://www.openstreetmap.org/#map=14/48.1113/-1.6800';

get_header();
?>
<main id="primary" class="site-main">
	<?php
	while ( have_posts() ) :
		the_post();
		vilaine_cycles_page_hero(
			array(
				'eyebrow'  => __( 'Vilaine Cycles · Rennes', 'vilaine-cycles' ),
				'title'    => get_the_title(),
				'lead'     => has_excerpt() ? get_the_excerpt() : __( 'Un magasin de proximité au bord de la Vilaine, pour choisir, essayer et entretenir votre vélo.', 'vilaine-cycles' ),
				'image_id' => (int) get_post_thumbnail_id(),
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

	<section class="section section--white" aria-labelledby="store-map-title">
		<div class="container">
			<div class="atelier-panel store-panel">
				<div class="store-panel__mark">
					<svg class="brand-mark" viewBox="0 0 64 64" aria-hidden="true" focusable="false">
						<g fill="none" stroke="#FAF8F4" stroke-linecap="round" stroke-linejoin="round" stroke-width="3">
							<circle cx="14" cy="34" r="10"></circle>
							<circle cx="48" cy="34" r="10"></circle>
							<path d="M14 34h14l-5-15h19l6 15M23 19l5 15 15-15M21 17h8"></path>
						</g>
						<path d="M5 53q7-6 14 0t14 0t14 0t14 0" fill="none" stroke="#9BD1BD" stroke-linecap="round" stroke-width="3"></path>
						<path d="M19 17h10" stroke="#F2994A" stroke-linecap="round" stroke-width="3"></path>
					</svg>
				</div>
				<div>
					<p class="eyebrow"><?php esc_html_e( 'Nous trouver', 'vilaine-cycles' ); ?></p>
					<h2 id="store-map-title"><?php esc_html_e( 'Au bord de la Vilaine.', 'vilaine-cycles' ); ?></h2>
					<p class="atelier-panel__address"><?php esc_html_e( '12 quai de la Vilaine · 35000 Rennes', 'vilaine-cycles' ); ?></p>
					<a class="button" href="<?php echo esc_url( $map_url ); ?>" target="_blank" rel="noopener noreferrer">
						<?php esc_html_e( 'Voir Rennes sur OpenStreetMap', 'vilaine-cycles' ); ?>
						<span class="screen-reader-text"><?php esc_html_e( '(nouvel onglet)', 'vilaine-cycles' ); ?></span>
					</a>
				</div>
			</div>
		</div>
	</section>
</main>
<?php
get_footer();
