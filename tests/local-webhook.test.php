<?php
define( 'ABSPATH', __DIR__ . DIRECTORY_SEPARATOR );

$filters = array();
function add_filter( $hook, $callback, $priority = 10, $accepted_args = 1 ): void {
	global $filters;
	$filters[ $hook ] = $callback;
}
function wp_parse_url( string $url ): array {
	return parse_url( $url );
}
class Test_Local_Webhook {
	private $name;
	public function __construct( string $name ) {
		$this->name = $name;
	}
	public function get_name(): string {
		return $this->name;
	}
}

require dirname( __DIR__ ) . '/mu-plugins/vilaine-local-webhook.php';
$filter = $filters['http_request_host_is_external'];
if ( ! $filter( false, 'host.docker.internal', 'http://host.docker.internal:8765/' ) ) {
	throw new RuntimeException( 'The local demonstration receiver must be reachable' );
}
$ports = $filters['http_allowed_safe_ports']( array( 80, 443, 8080 ), 'host.docker.internal', 'http://host.docker.internal:8765/' );
if ( ! in_array( 8765, $ports, true ) ) {
	throw new RuntimeException( 'The receiver port must be allowed for the exact local endpoint' );
}
if ( $filter( false, 'host.docker.internal', 'http://host.docker.internal:8766/' ) ) {
	throw new RuntimeException( 'Other ports must remain blocked' );
}
if ( in_array( 8765, $filters['http_allowed_safe_ports']( array( 80, 443, 8080 ), 'host.docker.internal', 'http://host.docker.internal:8766/' ), true ) ) {
	throw new RuntimeException( 'The local allowlist must not open other ports' );
}
if ( $filter( false, 'host.docker.internal', 'http://host.docker.internal:8765/admin' ) ) {
	throw new RuntimeException( 'Other paths must remain blocked' );
}
if ( ! $filter( true, 'example.com', 'https://example.com/' ) ) {
	throw new RuntimeException( 'Existing external host decisions must be preserved' );
}
$delivery_filter = $filters['woocommerce_webhook_deliver_async'];
if ( $delivery_filter( true, new Test_Local_Webhook( 'Vilaine local order created' ) ) ) {
	throw new RuntimeException( 'The local demonstration webhook must deliver synchronously' );
}
if ( ! $delivery_filter( true, new Test_Local_Webhook( 'Another webhook' ) ) ) {
	throw new RuntimeException( 'Other WooCommerce webhooks must keep their delivery mode' );
}
echo "Local webhook allowlist tests passed." . PHP_EOL;
