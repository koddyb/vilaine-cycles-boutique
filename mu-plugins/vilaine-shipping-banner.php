<?php
defined( 'ABSPATH' ) || exit;

function vilaine_shipping_free_threshold(): float {
	$threshold = 50.0;
	if ( ! class_exists( 'WC_Shipping_Zones' ) ) {
		return $threshold;
	}

	foreach ( WC_Shipping_Zones::get_zones() as $zone_data ) {
		if ( 'France' !== ( $zone_data['zone_name'] ?? '' ) ) {
			continue;
		}
		$zone = new WC_Shipping_Zone( (int) $zone_data['zone_id'] );
		foreach ( $zone->get_shipping_methods() as $method ) {
			if ( 'free_shipping' !== $method->id || 'yes' !== $method->enabled ) {
				continue;
			}
			$settings = get_option( 'woocommerce_free_shipping_' . $method->get_instance_id() . '_settings', array() );
			if ( isset( $settings['min_amount'] ) && is_numeric( $settings['min_amount'] ) ) {
				return (float) $settings['min_amount'];
			}
		}
	}

	return $threshold;
}

function vilaine_render_shipping_banner(): void {
	$threshold = number_format_i18n( vilaine_shipping_free_threshold(), 0 );
	echo '<div class="vilaine-shipping-banner"><p>' . esc_html__( 'Livraison offerte dès', 'vilaine-cycles' ) . ' <strong>' . esc_html( $threshold ) . ' €</strong></p></div>';
}
add_action( 'wp_body_open', 'vilaine_render_shipping_banner', 5 );
