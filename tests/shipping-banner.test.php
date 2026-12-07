<?php
define( 'ABSPATH', __DIR__ . DIRECTORY_SEPARATOR );

$hooks = array();
function add_action( $hook, $callback, $priority = 10 ): void {
	global $hooks;
	$hooks[ $hook ] = array( $callback, $priority );
}
function esc_html__( string $text, string $domain = '' ): string {
	return $text;
}
function esc_html( string $text ): string {
	return htmlspecialchars( $text, ENT_QUOTES, 'UTF-8' );
}
function number_format_i18n( float $number, int $decimals = 0 ): string {
	return number_format( $number, $decimals, ',', ' ' );
}
function get_option( string $key, $default = false ) {
	return $GLOBALS['shipping_settings'][ $key ] ?? $default;
}

class WC_Shipping_Zones {
	public static $zones = array();
	public static function get_zones(): array {
		return self::$zones;
	}
}
class WC_Shipping_Zone {
	private $id;
	public static $methods = array();
	public function __construct( int $id ) {
		$this->id = $id;
	}
	public function get_shipping_methods(): array {
		return self::$methods[ $this->id ] ?? array();
	}
}
class Test_Free_Shipping_Method {
	public $id = 'free_shipping';
	public $enabled = 'yes';
	private $instance_id = 4;
	public function get_instance_id(): int {
		return $this->instance_id;
	}
}

require dirname( __DIR__ ) . '/mu-plugins/vilaine-shipping-banner.php';
if ( count( file( dirname( __DIR__ ) . '/mu-plugins/vilaine-shipping-banner.php' ) ) >= 50 ) {
	throw new RuntimeException( 'Shipping banner plugin must remain under 50 lines' );
}
if ( ! isset( $hooks['wp_body_open'] ) || 5 !== $hooks['wp_body_open'][1] ) {
	throw new RuntimeException( 'Banner must render on every page at wp_body_open' );
}

if ( 50.0 !== vilaine_shipping_free_threshold() ) {
	throw new RuntimeException( 'Missing method must use the 50 EUR fallback' );
}
WC_Shipping_Zones::$zones = array( array( 'zone_name' => 'France', 'zone_id' => 8 ) );
WC_Shipping_Zone::$methods[8] = array( new Test_Free_Shipping_Method() );
$GLOBALS['shipping_settings']['woocommerce_free_shipping_4_settings'] = array( 'min_amount' => '75' );
if ( 75.0 !== vilaine_shipping_free_threshold() ) {
	throw new RuntimeException( 'Banner must use the France free-shipping setting' );
}

ob_start();
vilaine_render_shipping_banner();
$markup = ob_get_clean();
if ( false === strpos( $markup, '75' ) || false === strpos( $markup, 'vilaine-shipping-banner' ) ) {
	throw new RuntimeException( 'Banner output is missing the configured threshold' );
}
echo "Shipping banner tests passed." . PHP_EOL;
