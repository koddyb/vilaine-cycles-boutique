<?php
/**
 * Vilaine Cycles theme setup.
 *
 * @package Vilaine_Cycles
 */

defined( 'ABSPATH' ) || exit;

function vilaine_cycles_setup(): void {
	load_theme_textdomain( 'vilaine-cycles', get_template_directory() . '/languages' );

	add_theme_support( 'title-tag' );
	add_theme_support( 'post-thumbnails' );
	add_theme_support(
		'custom-logo',
		array(
			'height'      => 64,
			'width'       => 300,
			'flex-height' => true,
			'flex-width'  => true,
		)
	);
	add_theme_support(
		'html5',
		array(
			'search-form',
			'gallery',
			'caption',
			'style',
			'script',
			'comment-list',
			'comment-form',
		)
	);
	add_theme_support( 'woocommerce' );
	add_theme_support( 'wc-product-gallery-zoom' );
	add_theme_support( 'wc-product-gallery-lightbox' );
	add_theme_support( 'wc-product-gallery-slider' );

	register_nav_menus(
		array(
			'primary' => __( 'Navigation principale', 'vilaine-cycles' ),
			'footer'  => __( 'Navigation de pied de page', 'vilaine-cycles' ),
		)
	);
}
add_action( 'after_setup_theme', 'vilaine_cycles_setup' );

function vilaine_cycles_enqueue_styles(): void {
	$theme = wp_get_theme();

	wp_enqueue_style(
		'vilaine-cycles',
		get_stylesheet_uri(),
		array(),
		$theme->get( 'Version' )
	);
}
add_action( 'wp_enqueue_scripts', 'vilaine_cycles_enqueue_styles' );

function vilaine_cycles_woocommerce_wrapper_start(): void {
	echo '<main id="primary" class="site-main wc-main"><div class="container">';
}

function vilaine_cycles_woocommerce_wrapper_end(): void {
	echo '</div></main>';
}

function vilaine_cycles_woocommerce_setup(): void {
	remove_action( 'woocommerce_before_main_content', 'woocommerce_output_content_wrapper', 10 );
	remove_action( 'woocommerce_after_main_content', 'woocommerce_output_content_wrapper_end', 10 );
	add_action( 'woocommerce_before_main_content', 'vilaine_cycles_woocommerce_wrapper_start', 10 );
	add_action( 'woocommerce_after_main_content', 'vilaine_cycles_woocommerce_wrapper_end', 10 );

	// The theme registers no sidebar: without this, WordPress falls back to its
	// default widgets (search, pages, archives, categories) under shop pages.
	remove_action( 'woocommerce_sidebar', 'woocommerce_get_sidebar', 10 );
}
add_action( 'after_setup_theme', 'vilaine_cycles_woocommerce_setup' );

function vilaine_cycles_shop_url(): string {
	if ( function_exists( 'wc_get_page_permalink' ) ) {
		$shop_url = wc_get_page_permalink( 'shop' );
		if ( $shop_url ) {
			return $shop_url;
		}
	}

	return home_url( '/' );
}

function vilaine_cycles_category_url( string $slug ): string {
	$category = get_term_by( 'slug', $slug, 'product_cat' );
	if ( $category && ! is_wp_error( $category ) ) {
		$url = get_term_link( $category );
		if ( ! is_wp_error( $url ) ) {
			return $url;
		}
	}

	return vilaine_cycles_shop_url();
}

function vilaine_cycles_primary_menu_fallback(): void {
	$items = array(
		array(
			'label' => __( 'Boutique', 'vilaine-cycles' ),
			'url'   => vilaine_cycles_shop_url(),
		),
		array(
			'label' => __( 'Tous les vélos', 'vilaine-cycles' ),
			'url'   => vilaine_cycles_category_url( 'velos' ),
		),
		array(
			'label' => __( 'Accessoires', 'vilaine-cycles' ),
			'url'   => vilaine_cycles_category_url( 'accessoires' ),
		),
	);

	$workshop_page_url = vilaine_cycles_published_page_url( get_page_by_path( 'atelier' ) );
	$items[]           = array(
		'label' => __( 'Atelier', 'vilaine-cycles' ),
		'url'   => $workshop_page_url ? $workshop_page_url : vilaine_cycles_category_url( 'atelier' ),
	);

	$store_page_url = vilaine_cycles_published_page_url( get_page_by_path( 'le-magasin' ) );
	if ( $store_page_url ) {
		$items[] = array(
			'label' => __( 'Le magasin', 'vilaine-cycles' ),
			'url'   => $store_page_url,
		);
	}

	echo '<ul class="menu">';
	foreach ( $items as $item ) {
		printf(
			'<li><a href="%1$s">%2$s</a></li>',
			esc_url( $item['url'] ),
			esc_html( $item['label'] )
		);
	}
	echo '</ul>';
}

/**
 * Permalink of a published page, or an empty string.
 *
 * @param int|WP_Post|null $page Page ID or object.
 */
function vilaine_cycles_published_page_url( $page ): string {
	$page = $page ? get_post( $page ) : null;

	if ( ! $page instanceof WP_Post || 'page' !== $page->post_type || 'publish' !== $page->post_status ) {
		return '';
	}

	$url = get_permalink( $page );

	return $url ? $url : '';
}

/**
 * Legal pages created by scripts/setup-vente.sh, looked up at runtime.
 *
 * @return array<int, array{label: string, url: string}> Links whose page exists.
 */
function vilaine_cycles_legal_links(): array {
	$terms_url = vilaine_cycles_published_page_url( (int) get_option( 'woocommerce_terms_page_id' ) );
	if ( ! $terms_url ) {
		$terms_url = vilaine_cycles_published_page_url( get_page_by_path( 'conditions-generales-de-vente' ) );
	}

	$privacy_url = function_exists( 'get_privacy_policy_url' ) ? get_privacy_policy_url() : '';
	if ( ! $privacy_url ) {
		$privacy_url = vilaine_cycles_published_page_url( get_page_by_path( 'politique-de-confidentialite' ) );
	}

	$links = array(
		array(
			'label' => __( 'Mentions légales', 'vilaine-cycles' ),
			'url'   => vilaine_cycles_published_page_url( get_page_by_path( 'mentions-legales' ) ),
		),
		array(
			'label' => __( 'Conditions générales de vente', 'vilaine-cycles' ),
			'url'   => $terms_url,
		),
		array(
			'label' => __( 'Politique de confidentialité', 'vilaine-cycles' ),
			'url'   => $privacy_url,
		),
	);

	return array_values(
		array_filter(
			$links,
			static function ( array $link ): bool {
				return '' !== $link['url'];
			}
		)
	);
}

function vilaine_cycles_footer_menu_fallback(): void {
	$links = vilaine_cycles_legal_links();

	$account_url = function_exists( 'wc_get_page_permalink' ) ? vilaine_cycles_published_page_url( wc_get_page_id( 'myaccount' ) ) : '';
	if ( $account_url ) {
		$links[] = array(
			'label' => __( 'Mon compte', 'vilaine-cycles' ),
			'url'   => $account_url,
		);
	}

	$shipping_url = vilaine_cycles_published_page_url( get_page_by_path( 'livraison-et-retours' ) );
	if ( $shipping_url ) {
		$links[] = array(
			'label' => __( 'Livraison et retours', 'vilaine-cycles' ),
			'url'   => $shipping_url,
		);
	}

	if ( ! $links ) {
		return;
	}

	echo '<ul class="footer-links">';
	foreach ( $links as $link ) {
		printf(
			'<li><a href="%1$s">%2$s</a></li>',
			esc_url( $link['url'] ),
			esc_html( $link['label'] )
		);
	}
	echo '</ul>';
}

/**
 * Hero banner for inner pages, in the style of the homepage hero.
 *
 * @param array{eyebrow: string, title: string, lead: string, image_id?: int} $args Hero content.
 */
function vilaine_cycles_page_hero( array $args ): void {
	$image_id = isset( $args['image_id'] ) ? (int) $args['image_id'] : 0;
	?>
	<section class="hero hero--page" aria-labelledby="page-hero-title">
		<div class="hero-copy">
			<p class="eyebrow"><?php echo esc_html( $args['eyebrow'] ); ?></p>
			<h1 id="page-hero-title"><?php echo esc_html( $args['title'] ); ?></h1>
			<?php if ( '' !== $args['lead'] ) : ?>
				<p class="hero-lead"><?php echo esc_html( $args['lead'] ); ?></p>
			<?php endif; ?>
		</div>
		<div class="hero-visual<?php echo $image_id ? '' : ' hero-visual--mark'; ?>">
			<?php if ( $image_id ) : ?>
				<?php echo wp_get_attachment_image( $image_id, 'large', false, array( 'alt' => '', 'loading' => 'eager', 'fetchpriority' => 'high' ) ); ?>
			<?php else : ?>
				<svg class="hero-mark" viewBox="0 0 64 64" aria-hidden="true" focusable="false">
					<g fill="none" stroke="#FAF8F4" stroke-linecap="round" stroke-linejoin="round" stroke-width="2">
						<circle cx="14" cy="34" r="10"></circle>
						<circle cx="48" cy="34" r="10"></circle>
						<path d="M14 34h14l-5-15h19l6 15M23 19l5 15 15-15M21 17h8"></path>
					</g>
					<path d="M5 53q7-6 14 0t14 0t14 0t14 0" fill="none" stroke="#9BD1BD" stroke-linecap="round" stroke-width="2"></path>
					<path d="M19 17h10" stroke="#F2994A" stroke-linecap="round" stroke-width="2"></path>
				</svg>
			<?php endif; ?>
		</div>
	</section>
	<?php
}

/**
 * Image for an inner page hero: the page's featured image, else a product image of a category.
 *
 * @param string $category_slug Product category used as fallback.
 */
function vilaine_cycles_page_hero_image_id( string $category_slug = '' ): int {
	$image_id = (int) get_post_thumbnail_id();

	if ( ! $image_id && '' !== $category_slug && function_exists( 'wc_get_products' ) ) {
		$products = wc_get_products(
			array(
				'status'   => 'publish',
				'limit'    => 1,
				'category' => array( $category_slug ),
			)
		);
		if ( $products ) {
			$image_id = (int) $products[0]->get_image_id();
		}
	}

	return $image_id;
}
