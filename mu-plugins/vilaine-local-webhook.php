<?php
defined( 'ABSPATH' ) || exit;

function vilaine_allow_local_webhook_receiver( bool $external, string $host, string $url ): bool {
	$parts = wp_parse_url( $url );

	return $external || (
		'host.docker.internal' === strtolower( $host )
		&& 'http' === ( $parts['scheme'] ?? '' )
		&& 8765 === ( $parts['port'] ?? 0 )
		&& '/' === ( $parts['path'] ?? '/' )
	);
}
add_filter( 'http_request_host_is_external', 'vilaine_allow_local_webhook_receiver', 10, 3 );

function vilaine_allow_local_webhook_port( array $ports, string $host, string $url ): array {
	if ( vilaine_allow_local_webhook_receiver( false, $host, $url ) ) {
		$ports[] = 8765;
	}

	return array_unique( $ports );
}
add_filter( 'http_allowed_safe_ports', 'vilaine_allow_local_webhook_port', 10, 3 );

function vilaine_deliver_local_webhook_immediately( bool $async, $webhook ): bool {
	if ( is_object( $webhook ) && 'Vilaine local order created' === $webhook->get_name() ) {
		return false;
	}

	return $async;
}
add_filter( 'woocommerce_webhook_deliver_async', 'vilaine_deliver_local_webhook_immediately', 10, 2 );
