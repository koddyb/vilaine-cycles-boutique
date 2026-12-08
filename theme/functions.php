<?php
/**
 * Vilaine Cycles block child theme.
 *
 * Only registers what theme.json cannot: the pattern category and two block
 * style variations whose colors are defined in theme.json
 * (styles.blocks.core/group.variations), never in the templates.
 *
 * @package vilaine-cycles
 */

declare( strict_types=1 );

if ( ! defined( 'ABSPATH' ) ) {
	exit;
}

add_action(
	'init',
	static function (): void {
		register_block_pattern_category(
			'vilaine-cycles',
			array( 'label' => __( 'Vilaine Cycles', 'vilaine-cycles' ) )
		);

		// Dark slate section (hero, footer) and white card; styles in theme.json.
		register_block_style(
			'core/group',
			array(
				'name'  => 'vc-slate',
				'label' => __( 'Fond ardoise', 'vilaine-cycles' ),
			)
		);
		register_block_style(
			'core/group',
			array(
				'name'  => 'vc-card',
				'label' => __( 'Carte blanche', 'vilaine-cycles' ),
			)
		);
	}
);

/**
 * URL of the shop page, read from the WooCommerce option (no hard-coded slug).
 * Falls back to the product archive query when WooCommerce is inactive.
 */
function vilaine_cycles_shop_url(): string {
	if ( function_exists( 'wc_get_page_permalink' ) ) {
		return (string) wc_get_page_permalink( 'shop' );
	}
	return home_url( '/?post_type=product' );
}

/**
 * URL of a product category archive, by slug, or the shop URL when missing.
 */
function vilaine_cycles_category_url( string $slug ): string {
	$link = get_term_link( $slug, 'product_cat' );
	return is_wp_error( $link ) ? vilaine_cycles_shop_url() : $link;
}

/**
 * Hide the "free delivery" promise of the product page (list item with the
 * class "vc-free-shipping") on virtual products: workshop packages are not shipped.
 */
add_filter(
	'render_block_core/list-item',
	static function ( string $content, array $block ): string {
		$class = (string) ( $block['attrs']['className'] ?? '' );
		if ( ! str_contains( $class, 'vc-free-shipping' ) || ! function_exists( 'wc_get_product' ) || ! is_singular( 'product' ) ) {
			return $content;
		}
		$product = wc_get_product( get_queried_object_id() );
		return ( $product && $product->is_virtual() ) ? '' : $content;
	},
	10,
	2
);
