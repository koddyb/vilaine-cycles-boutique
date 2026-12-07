<?php
/**
 * Plugin Name: Vilaine Cycles - memory limit
 * Description: Raises the PHP memory limit to 256M when it is lower.
 * WooCommerce + Stripe need more than PHP's default 128M, on the web and in WP-CLI.
 * Must-use plugins load before regular plugins, so this applies to both.
 */

defined( 'ABSPATH' ) || exit;

function vilaine_raise_memory_limit(): void {
	$target  = '256M';
	$current = (string) ini_get( 'memory_limit' );

	// -1 means unlimited: never lower it.
	if ( '-1' === $current ) {
		return;
	}
	if ( wp_convert_hr_to_bytes( $current ) < wp_convert_hr_to_bytes( $target ) ) {
		ini_set( 'memory_limit', $target ); // phpcs:ignore WordPress.PHP.IniSet.memory_limit_Disallowed
	}
}
vilaine_raise_memory_limit();
