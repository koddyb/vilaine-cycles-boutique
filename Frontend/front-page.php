<?php
/**
 * Store homepage.
 *
 * @package Vilaine_Cycles
 */

defined( 'ABSPATH' ) || exit;

$featured_products = function_exists( 'wc_get_products' )
	? wc_get_products(
		array(
			'status'   => 'publish',
			'limit'    => 4,
			'featured' => true,
			'category' => array( 'velos' ),
		)
	)
	: array();
$hero_product = ! empty( $featured_products ) ? $featured_products[0] : null;

$category_details = array(
	'velos'       => array(
		'title'       => __( 'Vélos', 'vilaine-cycles' ),
		'description' => __( 'Ville, électrique, VTC, route et enfant.', 'vilaine-cycles' ),
	),
	'accessoires' => array(
		'title'       => __( 'Accessoires', 'vilaine-cycles' ),
		'description' => __( 'Tout pour rouler confortablement et en sécurité.', 'vilaine-cycles' ),
	),
	'atelier'     => array(
		'title'       => __( 'Atelier', 'vilaine-cycles' ),
		'description' => __( 'Entretien et réparations par forfait.', 'vilaine-cycles' ),
	),
);

get_header();
?>
<main id="primary" class="site-main">
	<section class="container hero" aria-labelledby="hero-title">
		<div class="hero-copy">
			<p class="eyebrow"><?php esc_html_e( 'Votre magasin de vélos à Rennes', 'vilaine-cycles' ); ?></p>
			<h1 id="hero-title"><?php esc_html_e( 'La ville se vit mieux à vélo.', 'vilaine-cycles' ); ?></h1>
			<p class="hero-lead"><?php esc_html_e( 'Trouvez le vélo qui vous ressemble. Nous vous conseillons et l’ajustons pour vos trajets rennais comme pour vos échappées.', 'vilaine-cycles' ); ?></p>
			<div class="hero-actions">
				<a class="button" href="<?php echo esc_url( vilaine_cycles_category_url( 'velos' ) ); ?>"><?php esc_html_e( 'Trouver mon vélo', 'vilaine-cycles' ); ?></a>
				<a class="button button--outline" href="<?php echo esc_url( vilaine_cycles_category_url( 'atelier' ) ); ?>"><?php esc_html_e( 'Découvrir l’atelier', 'vilaine-cycles' ); ?></a>
			</div>
		</div>
		<div class="hero-visual">
			<?php if ( $hero_product ) : ?>
				<?php echo wp_kses_post( $hero_product->get_image( 'large', array( 'loading' => 'eager', 'fetchpriority' => 'high' ) ) ); ?>
				<p class="hero-note"><?php echo esc_html( $hero_product->get_name() ); ?></p>
			<?php else : ?>
				<div class="hero-note"><?php esc_html_e( 'Des vélos choisis avec soin, au bord de la Vilaine.', 'vilaine-cycles' ); ?></div>
			<?php endif; ?>
		</div>
	</section>

	<section class="section section--white" aria-labelledby="categories-title">
		<div class="container">
			<div class="section-heading">
				<div>
					<p class="eyebrow"><?php esc_html_e( 'À chacun sa route', 'vilaine-cycles' ); ?></p>
					<h2 id="categories-title"><?php esc_html_e( 'Tout pour prendre la route.', 'vilaine-cycles' ); ?></h2>
				</div>
				<p><?php esc_html_e( 'Du premier vélo aux trajets quotidiens, trouvez votre compagnon de route et les conseils qui vont avec.', 'vilaine-cycles' ); ?></p>
			</div>
			<div class="category-grid">
				<?php foreach ( $category_details as $slug => $details ) : ?>
					<?php
					$term = get_term_by( 'slug', $slug, 'product_cat' );
					if ( ! $term || is_wp_error( $term ) ) {
						continue;
					}
					$thumbnail_id = (int) get_term_meta( $term->term_id, 'thumbnail_id', true );
					if ( ! $thumbnail_id && function_exists( 'wc_get_products' ) ) {
						$category_products = wc_get_products(
							array(
								'status'   => 'publish',
								'limit'    => 1,
								'category' => array( $slug ),
							)
						);
						if ( $category_products ) {
							$thumbnail_id = $category_products[0]->get_image_id();
						}
					}
					$category_url = get_term_link( $term );
					if ( is_wp_error( $category_url ) ) {
						continue;
					}
					?>
					<a class="category-card" href="<?php echo esc_url( $category_url ); ?>">
						<?php
						if ( $thumbnail_id ) {
							echo wp_get_attachment_image( $thumbnail_id, 'large', false, array( 'alt' => '', 'loading' => 'lazy' ) );
						}
						?>
						<div class="category-card-copy">
							<h3><?php echo esc_html( $details['title'] ); ?></h3>
							<p><?php echo esc_html( $details['description'] ); ?></p>
						</div>
					</a>
				<?php endforeach; ?>
			</div>
		</div>
	</section>

	<section class="section rental-section" aria-labelledby="rentals-title">
		<div class="container">
			<div class="rental-section__intro">
				<div>
					<p class="eyebrow"><?php esc_html_e( 'Envie d’essayer avant d’acheter ?', 'vilaine-cycles' ); ?></p>
					<h2 id="rentals-title"><?php esc_html_e( 'Votre prochaine balade commence ici.', 'vilaine-cycles' ); ?></h2>
				</div>
				<p><?php esc_html_e( 'Réservez un vélo pour une demi-journée de 4 heures ou une journée complète. Choisissez la date et le créneau sur la fiche du vélo.', 'vilaine-cycles' ); ?></p>
			</div>
			<?php echo do_shortcode( '[vilaine_rentals limit="3"]' ); ?>
			<?php
			$rentals_page_id = (int) get_option( 'vilaine_rentals_page_id' );
			$rentals_url     = $rentals_page_id ? get_permalink( $rentals_page_id ) : home_url( '/location/' );
			?>
			<a class="button button--outline rental-section__link" href="<?php echo esc_url( $rentals_url ); ?>"><?php esc_html_e( 'Voir tous les vélos à louer', 'vilaine-cycles' ); ?></a>
		</div>
	</section>

	<section class="section shop-section" aria-labelledby="featured-title">
		<div class="container">
			<div class="section-heading">
				<div>
					<p class="eyebrow"><?php esc_html_e( 'Sélection du magasin', 'vilaine-cycles' ); ?></p>
					<h2 id="featured-title"><?php esc_html_e( 'Nos vélos à la une.', 'vilaine-cycles' ); ?></h2>
				</div>
				<a class="button button--outline" href="<?php echo esc_url( vilaine_cycles_category_url( 'velos' ) ); ?>"><?php esc_html_e( 'Voir tous les vélos', 'vilaine-cycles' ); ?></a>
			</div>
			<?php if ( $featured_products ) : ?>
				<?php echo do_shortcode( '[products limit="4" columns="4" category="velos" visibility="featured"]' ); ?>
			<?php else : ?>
				<p><?php esc_html_e( 'Notre sélection de vélos arrive bientôt. Passez nous voir au magasin pour découvrir les modèles disponibles.', 'vilaine-cycles' ); ?></p>
			<?php endif; ?>
		</div>
	</section>

	<section class="section section--white" aria-labelledby="atelier-title">
		<div class="container">
			<div class="atelier-panel">
				<div>
					<p class="eyebrow"><?php esc_html_e( 'L’atelier Vilaine Cycles', 'vilaine-cycles' ); ?></p>
					<h2 id="atelier-title"><?php esc_html_e( 'Votre vélo mérite un réglage aux petits soins.', 'vilaine-cycles' ); ?></h2>
					<p><?php esc_html_e( 'Révision, réglages ou réparation : choisissez le forfait adapté et retrouvez notre atelier au 12 quai de la Vilaine, à Rennes.', 'vilaine-cycles' ); ?></p>
				</div>
				<a class="button" href="<?php echo esc_url( vilaine_cycles_category_url( 'atelier' ) ); ?>"><?php esc_html_e( 'Voir les forfaits atelier', 'vilaine-cycles' ); ?></a>
			</div>
		</div>
	</section>

	<section class="section" aria-label="<?php esc_attr_e( 'Nos engagements', 'vilaine-cycles' ); ?>">
		<div class="container trust-grid">
			<div class="trust-item">
				<h3><?php esc_html_e( 'Conseil rennais', 'vilaine-cycles' ); ?></h3>
				<p><?php esc_html_e( 'Un magasin de proximité pour choisir le vélo adapté à vos trajets.', 'vilaine-cycles' ); ?></p>
			</div>
			<div class="trust-item">
				<h3><?php esc_html_e( 'Atelier sur place', 'vilaine-cycles' ); ?></h3>
				<p><?php esc_html_e( 'Des forfaits d’entretien et de réparation proposés en boutique.', 'vilaine-cycles' ); ?></p>
			</div>
			<div class="trust-item">
				<h3><?php esc_html_e( 'Au bord de la Vilaine', 'vilaine-cycles' ); ?></h3>
				<p><?php esc_html_e( 'Retrouvez-nous au 12 quai de la Vilaine, 35000 Rennes.', 'vilaine-cycles' ); ?></p>
			</div>
		</div>
	</section>
</main>
<?php
get_footer();
