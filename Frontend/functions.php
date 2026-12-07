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
	$rentals_page_id = (int) get_option( 'vilaine_rentals_page_id' );
	$rentals_url     = $rentals_page_id ? get_permalink( $rentals_page_id ) : home_url( '/location/' );
	$items = array(
		array(
			'label' => __( 'Tous les vélos', 'vilaine-cycles' ),
			'url'   => vilaine_cycles_category_url( 'velos' ),
		),
		array(
			'label' => __( 'Location', 'vilaine-cycles' ),
			'url'   => $rentals_url,
		),
		array(
			'label' => __( 'Accessoires', 'vilaine-cycles' ),
			'url'   => vilaine_cycles_category_url( 'accessoires' ),
		),
		array(
			'label' => __( 'Atelier', 'vilaine-cycles' ),
			'url'   => vilaine_cycles_category_url( 'atelier' ),
		),
	);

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

function vilaine_cycles_footer_menu_fallback(): void {
	$privacy_url = function_exists( 'get_privacy_policy_url' ) ? get_privacy_policy_url() : '';

	if ( ! $privacy_url ) {
		return;
	}

	printf(
		'<ul><li><a href="%1$s">%2$s</a></li></ul>',
		esc_url( $privacy_url ),
		esc_html__( 'Politique de confidentialité', 'vilaine-cycles' )
	);
}
