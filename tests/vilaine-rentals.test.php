<?php
/**
 * Focused tests for the rental booking rules.
 */

define( 'ABSPATH', dirname( __DIR__ ) . DIRECTORY_SEPARATOR );

function add_action( ...$arguments ): void {}
function add_filter( ...$arguments ): void {}
function add_shortcode( ...$arguments ): void {}
function __( string $text, ?string $domain = null ): string {
	return $text;
}

require dirname( __DIR__ ) . '/mu-plugins/vilaine-rentals.php';

function assert_same( $expected, $actual, string $message ): void {
	if ( $expected !== $actual ) {
		fwrite( STDERR, $message . ': expected ' . var_export( $expected, true ) . ', got ' . var_export( $actual, true ) . PHP_EOL );
		exit( 1 );
	}
}

assert_same( 10.0, vilaine_rentals_slot_price( 20, 'morning' ), 'Half-day rate' );
assert_same( 10.0, vilaine_rentals_slot_price( 20, 'afternoon' ), 'Afternoon rate' );
assert_same( 20.0, vilaine_rentals_slot_price( 20, 'full' ), 'Full-day rate' );
assert_same( 0.0, vilaine_rentals_slot_price( 20, 'overnight' ), 'Unknown slot rate' );
assert_same( true, vilaine_rentals_slots_conflict( 'morning', 'morning' ), 'Same half-day conflict' );
assert_same( false, vilaine_rentals_slots_conflict( 'morning', 'afternoon' ), 'Separate half-days do not conflict' );
assert_same( true, vilaine_rentals_slots_conflict( 'full', 'afternoon' ), 'Full day conflicts with afternoon' );
assert_same( false, vilaine_rentals_slots_conflict( 'overnight', 'morning' ), 'Unknown slot is not accepted' );
assert_same( true, vilaine_rentals_is_valid_date( '2026-12-08', '2026-12-07' ), 'Future date' );
assert_same( true, vilaine_rentals_is_valid_date( '2027-12-07', '2026-12-07' ), 'Last date in booking window' );
assert_same( false, vilaine_rentals_is_valid_date( '2027-12-08', '2026-12-07' ), 'Date beyond booking window' );
assert_same( false, vilaine_rentals_is_valid_date( '2026-12-06', '2026-12-07' ), 'Past date' );
assert_same( false, vilaine_rentals_is_valid_date( '2026-02-30', '2026-02-01' ), 'Impossible calendar date' );
assert_same( false, vilaine_rentals_is_valid_date( '2026/12/08', '2026-12-07' ), 'Unexpected date format' );

echo "Rental booking tests passed." . PHP_EOL;
