<?php
/**
 * Plugin Name: Vilaine Cycles - bike rentals
 * Description: Date and half-day bookings for the WooCommerce bicycle catalogue.
 */

defined( 'ABSPATH' ) || exit;

function vilaine_rentals_slots(): array {
	return array(
		'morning'   => __( 'Matin · 9 h–13 h', 'vilaine-cycles' ),
		'afternoon' => __( 'Après-midi · 14 h–18 h', 'vilaine-cycles' ),
		'full'      => __( 'Journée · 9 h–18 h', 'vilaine-cycles' ),
	);
}

function vilaine_rentals_slots_conflict( string $first, string $second ): bool {
	if ( ! isset( vilaine_rentals_slots()[ $first ], vilaine_rentals_slots()[ $second ] ) ) {
		return false;
	}

	return 'full' === $first || 'full' === $second || $first === $second;
}

function vilaine_rentals_slot_price( $daily_rate, string $slot ): float {
	$daily_rate = (float) $daily_rate;
	if ( ! is_finite( $daily_rate ) || $daily_rate <= 0 || ! isset( vilaine_rentals_slots()[ $slot ] ) ) {
		return 0.0;
	}

	return round( 'full' === $slot ? $daily_rate : $daily_rate / 2, 2 );
}

function vilaine_rentals_is_valid_date( string $date, ?string $today = null ): bool {
	if ( ! preg_match( '/^\d{4}-\d{2}-\d{2}$/', $date ) ) {
		return false;
	}

	$booking_date = DateTimeImmutable::createFromFormat( '!Y-m-d', $date );
	$errors       = DateTimeImmutable::getLastErrors();
	if ( ! $booking_date || ( $errors && ( $errors['warning_count'] || $errors['error_count'] ) ) || $booking_date->format( 'Y-m-d' ) !== $date ) {
		return false;
	}

	if ( null === $today ) {
		$today = function_exists( 'current_time' ) ? current_time( 'Y-m-d' ) : gmdate( 'Y-m-d' );
	}
	$today_date = DateTimeImmutable::createFromFormat( '!Y-m-d', $today );
	if ( ! $today_date || $today_date->format( 'Y-m-d' ) !== $today ) {
		return false;
	}

	return $date >= $today && $date <= $today_date->modify( '+365 days' )->format( 'Y-m-d' );
}

function vilaine_rentals_product_settings( $product ): ?array {
	if ( ! is_object( $product ) || ! method_exists( $product, 'get_id' ) ) {
		return null;
	}

	$product_id = (int) $product->get_id();
	if ( method_exists( $product, 'is_type' ) && $product->is_type( 'variation' ) ) {
		$product_id = (int) $product->get_parent_id();
	}

	if ( 'yes' !== get_post_meta( $product_id, '_vilaine_rental_enabled', true ) ) {
		return null;
	}

	$day_rate = (float) get_post_meta( $product_id, '_vilaine_rental_day_rate', true );
	$deposit  = (float) get_post_meta( $product_id, '_vilaine_rental_deposit', true );
	if ( ! is_finite( $day_rate ) || ! is_finite( $deposit ) || $day_rate <= 0 || $deposit < 0 ) {
		return null;
	}

	return array(
		'product_id' => $product_id,
		'day_rate'   => round( $day_rate, 2 ),
		'deposit'    => round( $deposit, 2 ),
	);
}

function vilaine_rentals_add_product_fields(): void {
	echo '<div class="options_group show_if_simple show_if_variable">';
	woocommerce_wp_checkbox(
		array(
			'id'          => '_vilaine_rental_enabled',
			'label'       => __( 'Disponible à la location', 'vilaine-cycles' ),
			'description' => __( 'Ajoute une réservation par date et créneau de 4 heures.', 'vilaine-cycles' ),
		)
	);
	woocommerce_wp_text_input(
		array(
			'id'                => '_vilaine_rental_day_rate',
			'label'             => __( 'Tarif de location par jour (€)', 'vilaine-cycles' ),
			'type'              => 'number',
			'desc_tip'          => true,
			'description'       => __( 'Le tarif d’un créneau de 4 heures correspond à la moitié du tarif journalier.', 'vilaine-cycles' ),
			'custom_attributes' => array(
				'min'  => '0',
				'step' => '0.01',
			),
		)
	);
	woocommerce_wp_text_input(
		array(
			'id'                => '_vilaine_rental_deposit',
			'label'             => __( 'Caution remboursable (€)', 'vilaine-cycles' ),
			'type'              => 'number',
			'desc_tip'          => true,
			'description'       => __( 'Montant facturé à la réservation puis remboursé manuellement après le retour du vélo.', 'vilaine-cycles' ),
			'custom_attributes' => array(
				'min'  => '0',
				'step' => '0.01',
			),
		)
	);
	echo '</div>';
}
add_action( 'woocommerce_product_options_pricing', 'vilaine_rentals_add_product_fields' );

function vilaine_rentals_save_product_fields( int $product_id ): void {
	if ( ! current_user_can( 'edit_product', $product_id ) || ! isset( $_POST['woocommerce_meta_nonce'] ) ) {
		return;
	}
	$nonce = sanitize_text_field( wp_unslash( $_POST['woocommerce_meta_nonce'] ) );
	if ( ! wp_verify_nonce( $nonce, 'woocommerce_save_data' ) ) {
		return;
	}

	update_post_meta( $product_id, '_vilaine_rental_enabled', isset( $_POST['_vilaine_rental_enabled'] ) ? 'yes' : 'no' );
	foreach ( array( '_vilaine_rental_day_rate', '_vilaine_rental_deposit' ) as $meta_key ) {
		$value = isset( $_POST[ $meta_key ] ) ? wc_format_decimal( wp_unslash( $_POST[ $meta_key ] ) ) : '';
		if ( '' !== $value && is_numeric( $value ) && (float) $value >= 0 ) {
			update_post_meta( $product_id, $meta_key, $value );
		} else {
			delete_post_meta( $product_id, $meta_key );
		}
	}
}
add_action( 'woocommerce_process_product_meta', 'vilaine_rentals_save_product_fields' );

function vilaine_rentals_render_booking_options(): void {
	global $product;
	$settings = vilaine_rentals_product_settings( $product );
	if ( ! $settings ) {
		return;
	}

	$today = current_time( 'Y-m-d' );
	$max_date = ( new DateTimeImmutable( $today, wp_timezone() ) )->modify( '+365 days' )->format( 'Y-m-d' );
	?>
	<details class="vilaine-rental-booking" id="vilaine-rental-booking">
		<summary><?php esc_html_e( 'Louer ce vélo', 'vilaine-cycles' ); ?></summary>
		<div class="vilaine-rental-booking__content">
			<p><?php esc_html_e( 'Choisissez une date et un créneau de 4 heures. La journée complète comprend les deux créneaux.', 'vilaine-cycles' ); ?></p>
			<p class="vilaine-rental-booking__price">
				<?php
				printf(
					/* translators: %s: rental price for a four-hour slot */
					esc_html__( 'Demi-journée dès %s', 'vilaine-cycles' ),
					wp_strip_all_tags( wc_price( vilaine_rentals_slot_price( $settings['day_rate'], 'morning' ) ) )
				);
				?>
			</p>
			<label for="vilaine-rental-date-<?php echo esc_attr( (string) $product->get_id() ); ?>"><?php esc_html_e( 'Date de location', 'vilaine-cycles' ); ?></label>
			<input
				id="vilaine-rental-date-<?php echo esc_attr( (string) $product->get_id() ); ?>"
				name="vilaine_rental_date"
				type="date"
				min="<?php echo esc_attr( $today ); ?>"
				max="<?php echo esc_attr( $max_date ); ?>"
			>
			<label for="vilaine-rental-slot-<?php echo esc_attr( (string) $product->get_id() ); ?>"><?php esc_html_e( 'Créneau', 'vilaine-cycles' ); ?></label>
			<select id="vilaine-rental-slot-<?php echo esc_attr( (string) $product->get_id() ); ?>" name="vilaine_rental_slot">
				<?php foreach ( vilaine_rentals_slots() as $slot => $label ) : ?>
					<option value="<?php echo esc_attr( $slot ); ?>"><?php echo esc_html( $label ); ?></option>
				<?php endforeach; ?>
			</select>
			<p class="vilaine-rental-booking__deposit">
				<?php
				printf(
					/* translators: %s: refundable deposit amount */
					esc_html__( 'Caution remboursable au retour : %s. Elle sera facturée avec la location puis remboursée par le magasin après vérification.', 'vilaine-cycles' ),
					wp_strip_all_tags( wc_price( $settings['deposit'] ) )
				);
				?>
			</p>
			<?php wp_nonce_field( 'vilaine_rent_product', 'vilaine_rental_nonce' ); ?>
			<input type="hidden" name="add-to-cart" value="<?php echo esc_attr( (string) $product->get_id() ); ?>">
			<button type="submit" class="button alt" name="vilaine_booking_mode" value="rent">
				<?php esc_html_e( 'Ajouter la location au panier', 'vilaine-cycles' ); ?>
			</button>
		</div>
	</details>
	<?php
}
add_action( 'woocommerce_after_add_to_cart_button', 'vilaine_rentals_render_booking_options', 20 );

function vilaine_rentals_ordered_quantity( int $product_id, string $date, string $slot ): int {
	$orders = wc_get_orders(
		array(
			'limit'      => -1,
			'status'     => array( 'pending', 'on-hold', 'processing', 'completed' ),
			'return'     => 'objects',
			'meta_query' => array(
				array(
					'key'     => '_vilaine_booking_dates',
					'value'   => '|' . $date . '|',
					'compare' => 'LIKE',
				),
			),
		)
	);

	$quantity = 0;
	foreach ( $orders as $order ) {
		foreach ( $order->get_items( 'line_item' ) as $item ) {
			$item_product_id = (int) ( $item->get_variation_id() ?: $item->get_product_id() );
			if (
				'yes' === $item->get_meta( '_vilaine_rental', true )
				&& $item_product_id === $product_id
				&& $date === $item->get_meta( '_vilaine_rental_date', true )
				&& vilaine_rentals_slots_conflict( $slot, (string) $item->get_meta( '_vilaine_rental_slot', true ) )
			) {
				$quantity += (int) $item->get_quantity();
			}
		}
	}

	return $quantity;
}

function vilaine_rentals_cart_quantity( int $product_id, string $date, string $slot ): int {
	if ( ! function_exists( 'WC' ) || ! WC()->cart ) {
		return 0;
	}

	$quantity = 0;
	foreach ( WC()->cart->get_cart() as $cart_item ) {
		$item_product_id = (int) ( $cart_item['variation_id'] ?: $cart_item['product_id'] );
		if (
			! empty( $cart_item['vilaine_rental'] )
			&& $item_product_id === $product_id
			&& $date === $cart_item['vilaine_rental']['date']
			&& vilaine_rentals_slots_conflict( $slot, $cart_item['vilaine_rental']['slot'] )
		) {
			$quantity += (int) $cart_item['quantity'];
		}
	}

	return $quantity;
}

function vilaine_rentals_has_capacity( int $product_id, string $date, string $slot, int $quantity ): bool {
	$product = wc_get_product( $product_id );
	if ( ! $product || ! $product->is_in_stock() ) {
		return false;
	}

	$stock    = $product->get_stock_quantity();
	$capacity = $product->managing_stock() && null !== $stock ? max( 0, (int) $stock ) : 1;
	$booked   = vilaine_rentals_ordered_quantity( $product_id, $date, $slot );
	$in_cart  = vilaine_rentals_cart_quantity( $product_id, $date, $slot );

	return $capacity >= $booked + $in_cart + $quantity;
}

function vilaine_rentals_cart_has_rentals(): bool {
	if ( ! function_exists( 'WC' ) || ! WC()->cart ) {
		return false;
	}
	foreach ( WC()->cart->get_cart() as $cart_item ) {
		if ( ! empty( $cart_item['vilaine_rental'] ) ) {
			return true;
		}
	}

	return false;
}

function vilaine_rentals_cart_has_purchases(): bool {
	if ( ! function_exists( 'WC' ) || ! WC()->cart ) {
		return false;
	}
	foreach ( WC()->cart->get_cart() as $cart_item ) {
		if ( empty( $cart_item['vilaine_rental'] ) ) {
			return true;
		}
	}

	return false;
}

function vilaine_rentals_validate_add_to_cart( bool $passed, int $product_id, int $quantity, int $variation_id = 0 ): bool {
	$is_rental = isset( $_POST['vilaine_booking_mode'] ) && 'rent' === sanitize_key( wp_unslash( $_POST['vilaine_booking_mode'] ) );
	if ( ( $is_rental && vilaine_rentals_cart_has_purchases() ) || ( ! $is_rental && vilaine_rentals_cart_has_rentals() ) ) {
		wc_add_notice( __( 'Les locations et les achats doivent être réglés dans deux paniers séparés.', 'vilaine-cycles' ), 'error' );
		return false;
	}
	if ( ! $is_rental || ! $passed ) {
		return $passed;
	}

	$nonce = isset( $_POST['vilaine_rental_nonce'] ) ? sanitize_text_field( wp_unslash( $_POST['vilaine_rental_nonce'] ) ) : '';
	if ( ! wp_verify_nonce( $nonce, 'vilaine_rent_product' ) ) {
		wc_add_notice( __( 'La réservation a expiré. Rechargez la page du vélo et réessayez.', 'vilaine-cycles' ), 'error' );
		return false;
	}

	$selected_product_id = $variation_id ?: $product_id;
	$product             = wc_get_product( $selected_product_id );
	if ( ! $product || $product->is_type( 'variable' ) ) {
		wc_add_notice( __( 'Choisissez une taille et une couleur avant de réserver ce vélo.', 'vilaine-cycles' ), 'error' );
		return false;
	}
	if ( ! vilaine_rentals_product_settings( $product ) ) {
		wc_add_notice( __( 'Ce vélo n’est pas actuellement disponible à la location.', 'vilaine-cycles' ), 'error' );
		return false;
	}

	$date = isset( $_POST['vilaine_rental_date'] ) ? sanitize_text_field( wp_unslash( $_POST['vilaine_rental_date'] ) ) : '';
	$slot = isset( $_POST['vilaine_rental_slot'] ) ? sanitize_key( wp_unslash( $_POST['vilaine_rental_slot'] ) ) : '';
	if ( ! vilaine_rentals_is_valid_date( $date ) || ! isset( vilaine_rentals_slots()[ $slot ] ) ) {
		wc_add_notice( __( 'Choisissez une date valide et un créneau de location.', 'vilaine-cycles' ), 'error' );
		return false;
	}
	if ( ! vilaine_rentals_has_capacity( $selected_product_id, $date, $slot, max( 1, $quantity ) ) ) {
		wc_add_notice( __( 'Ce créneau n’a plus assez de vélos disponibles. Choisissez un autre créneau.', 'vilaine-cycles' ), 'error' );
		return false;
	}

	return true;
}
add_filter( 'woocommerce_add_to_cart_validation', 'vilaine_rentals_validate_add_to_cart', 10, 4 );

function vilaine_rentals_add_cart_item_data( array $cart_item_data, int $product_id, int $variation_id ): array {
	if ( ! isset( $_POST['vilaine_booking_mode'] ) || 'rent' !== sanitize_key( wp_unslash( $_POST['vilaine_booking_mode'] ) ) ) {
		return $cart_item_data;
	}

	$selected_product_id = $variation_id ?: $product_id;
	$product             = wc_get_product( $selected_product_id );
	$settings            = vilaine_rentals_product_settings( $product );
	if ( ! $settings ) {
		return $cart_item_data;
	}

	$cart_item_data['vilaine_rental'] = array(
		'product_id' => $selected_product_id,
		'date'       => sanitize_text_field( wp_unslash( $_POST['vilaine_rental_date'] ?? '' ) ),
		'slot'       => sanitize_key( wp_unslash( $_POST['vilaine_rental_slot'] ?? '' ) ),
		'day_rate'   => $settings['day_rate'],
		'deposit'    => $settings['deposit'],
	);

	return $cart_item_data;
}
add_filter( 'woocommerce_add_cart_item_data', 'vilaine_rentals_add_cart_item_data', 10, 3 );

function vilaine_rentals_set_cart_prices( $cart ): void {
	if ( is_admin() && ! wp_doing_ajax() ) {
		return;
	}
	foreach ( $cart->get_cart() as $cart_item ) {
		if ( empty( $cart_item['vilaine_rental'] ) ) {
			continue;
		}
		$price = vilaine_rentals_slot_price( $cart_item['vilaine_rental']['day_rate'], $cart_item['vilaine_rental']['slot'] );
		$cart_item['data']->set_price( $price );
	}
}
add_action( 'woocommerce_before_calculate_totals', 'vilaine_rentals_set_cart_prices', 20 );

function vilaine_rentals_add_deposit_fee( $cart ): void {
	if ( is_admin() && ! wp_doing_ajax() ) {
		return;
	}
	$deposit = 0.0;
	foreach ( $cart->get_cart() as $cart_item ) {
		if ( ! empty( $cart_item['vilaine_rental'] ) ) {
			$deposit += (float) $cart_item['vilaine_rental']['deposit'] * (int) $cart_item['quantity'];
		}
	}
	if ( $deposit > 0 ) {
		$cart->add_fee( __( 'Caution vélo — remboursable au retour', 'vilaine-cycles' ), $deposit, false );
	}
}
add_action( 'woocommerce_cart_calculate_fees', 'vilaine_rentals_add_deposit_fee' );

function vilaine_rentals_display_cart_item_data( array $item_data, array $cart_item ): array {
	if ( empty( $cart_item['vilaine_rental'] ) ) {
		return $item_data;
	}

	$booking = $cart_item['vilaine_rental'];
	$item_data[] = array(
		'key'   => __( 'Date de location', 'vilaine-cycles' ),
		'value' => esc_html( wp_date( 'd/m/Y', strtotime( $booking['date'] ) ) ),
	);
	$item_data[] = array(
		'key'   => __( 'Créneau', 'vilaine-cycles' ),
		'value' => esc_html( vilaine_rentals_slots()[ $booking['slot'] ] ),
	);

	return $item_data;
}
add_filter( 'woocommerce_get_item_data', 'vilaine_rentals_display_cart_item_data', 10, 2 );

function vilaine_rentals_validate_cart_before_checkout(): void {
	if ( ! function_exists( 'WC' ) || ! WC()->cart ) {
		return;
	}
	foreach ( WC()->cart->get_cart() as $cart_item ) {
		if ( empty( $cart_item['vilaine_rental'] ) ) {
			continue;
		}
		$booking = $cart_item['vilaine_rental'];
		$date    = isset( $booking['date'] ) ? (string) $booking['date'] : '';
		if ( ! vilaine_rentals_is_valid_date( $date ) ) {
			wc_add_notice( __( 'La date de location n’est plus valide. Retirez l’article puis choisissez une nouvelle date.', 'vilaine-cycles' ), 'error' );
			return;
		}
		if ( ! vilaine_rentals_has_capacity( (int) $booking['product_id'], $booking['date'], $booking['slot'], 0 ) ) {
			wc_add_notice( __( 'Un créneau de location vient de devenir indisponible. Retirez-le du panier puis choisissez une nouvelle date.', 'vilaine-cycles' ), 'error' );
			return;
		}
	}
}
add_action( 'woocommerce_check_cart_items', 'vilaine_rentals_validate_cart_before_checkout' );

function vilaine_rentals_add_order_dates( $order, array $data ): void {
	if ( ! function_exists( 'WC' ) || ! WC()->cart ) {
		return;
	}
	$dates = array();
	foreach ( WC()->cart->get_cart() as $cart_item ) {
		if ( ! empty( $cart_item['vilaine_rental'] ) ) {
			$dates[] = $cart_item['vilaine_rental']['date'];
		}
	}
	if ( $dates ) {
		$dates = array_unique( $dates );
		$order->update_meta_data( '_vilaine_booking_dates', '|' . implode( '|', $dates ) . '|' );
	}
}
add_action( 'woocommerce_checkout_create_order', 'vilaine_rentals_add_order_dates', 10, 2 );

function vilaine_rentals_add_order_item_meta( $item, string $cart_item_key, array $values, $order ): void {
	if ( empty( $values['vilaine_rental'] ) ) {
		return;
	}
	$booking = $values['vilaine_rental'];
	$item->add_meta_data( '_vilaine_rental', 'yes', true );
	$item->add_meta_data( '_vilaine_rental_date', $booking['date'], true );
	$item->add_meta_data( '_vilaine_rental_slot', $booking['slot'], true );
	$item->add_meta_data( '_vilaine_rental_deposit', $booking['deposit'], true );
	$item->add_meta_data( 'Date de location', wp_date( 'd/m/Y', strtotime( $booking['date'] ) ), true );
	$item->add_meta_data( 'Créneau', vilaine_rentals_slots()[ $booking['slot'] ], true );
}
add_action( 'woocommerce_checkout_create_order_line_item', 'vilaine_rentals_add_order_item_meta', 10, 4 );

function vilaine_rentals_order_is_rental_only( bool $can_reduce_stock, $order ): bool {
	$items = $order->get_items( 'line_item' );
	if ( ! $items ) {
		return $can_reduce_stock;
	}
	foreach ( $items as $item ) {
		if ( 'yes' !== $item->get_meta( '_vilaine_rental', true ) ) {
			return $can_reduce_stock;
		}
	}

	return false;
}
add_filter( 'woocommerce_can_reduce_order_stock', 'vilaine_rentals_order_is_rental_only', 10, 2 );

function vilaine_rentals_disable_shipping_for_rentals( bool $needs_shipping, $cart ): bool {
	if ( ! $cart->get_cart() ) {
		return $needs_shipping;
	}
	foreach ( $cart->get_cart() as $cart_item ) {
		if ( empty( $cart_item['vilaine_rental'] ) ) {
			return $needs_shipping;
		}
	}

	return false;
}
add_filter( 'woocommerce_cart_needs_shipping', 'vilaine_rentals_disable_shipping_for_rentals', 10, 2 );

function vilaine_rentals_require_stripe( array $gateways ): array {
	if ( ! vilaine_rentals_cart_has_rentals() ) {
		return $gateways;
	}

	return isset( $gateways['stripe'] ) ? array( 'stripe' => $gateways['stripe'] ) : array();
}
add_filter( 'woocommerce_available_payment_gateways', 'vilaine_rentals_require_stripe' );

function vilaine_rentals_no_payment_message( string $message ): string {
	if ( vilaine_rentals_cart_has_rentals() ) {
		return __( 'La location avec caution nécessite le paiement par carte Stripe. Vérifiez que Stripe est activé en mode test dans les réglages WooCommerce.', 'vilaine-cycles' );
	}

	return $message;
}
add_filter( 'woocommerce_no_available_payment_methods_message', 'vilaine_rentals_no_payment_message' );

function vilaine_rentals_shortcode( array $attributes = array() ): string {
	if ( ! function_exists( 'wc_get_products' ) ) {
		return '';
	}
	$attributes = shortcode_atts( array( 'limit' => 6 ), $attributes, 'vilaine_rentals' );
	$limit      = min( 12, max( 1, absint( $attributes['limit'] ) ) );
	$products   = wc_get_products(
		array(
			'status'      => 'publish',
			'limit'       => $limit,
			'stock_status'=> 'instock',
			'meta_key'    => '_vilaine_rental_enabled',
			'meta_value'  => 'yes',
			'orderby'     => 'menu_order',
			'order'       => 'ASC',
		)
	);
	if ( ! $products ) {
		return '<p class="rental-empty">' . esc_html__( 'Les vélos disponibles à la location seront bientôt affichés.', 'vilaine-cycles' ) . '</p>';
	}

	ob_start();
	?>
	<div class="rental-grid">
		<?php foreach ( $products as $product ) : ?>
			<?php $settings = vilaine_rentals_product_settings( $product ); ?>
			<?php if ( ! $settings ) : ?>
				<?php continue; ?>
			<?php endif; ?>
			<article class="rental-card">
				<a class="rental-card__image" href="<?php echo esc_url( get_permalink( $product->get_id() ) . '#vilaine-rental-booking' ); ?>">
					<?php echo wp_kses_post( $product->get_image( 'woocommerce_thumbnail', array( 'loading' => 'lazy' ) ) ); ?>
				</a>
				<div class="rental-card__body">
					<p class="eyebrow"><?php esc_html_e( 'Location à Rennes', 'vilaine-cycles' ); ?></p>
					<h3><a href="<?php echo esc_url( get_permalink( $product->get_id() ) . '#vilaine-rental-booking' ); ?>"><?php echo esc_html( $product->get_name() ); ?></a></h3>
					<p class="rental-card__rate">
						<?php
						printf(
							/* translators: %s: price for a four-hour rental */
							esc_html__( 'Dès %s / 4 h', 'vilaine-cycles' ),
							wp_strip_all_tags( wc_price( vilaine_rentals_slot_price( $settings['day_rate'], 'morning' ) ) )
						);
						?>
					</p>
					<a class="button button--outline" href="<?php echo esc_url( get_permalink( $product->get_id() ) . '#vilaine-rental-booking' ); ?>"><?php esc_html_e( 'Choisir un créneau', 'vilaine-cycles' ); ?></a>
				</div>
			</article>
		<?php endforeach; ?>
	</div>
	<?php
	return (string) ob_get_clean();
}
add_shortcode( 'vilaine_rentals', 'vilaine_rentals_shortcode' );
