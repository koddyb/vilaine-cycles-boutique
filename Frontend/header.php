<?php
/**
 * Site header.
 *
 * @package Vilaine_Cycles
 */

defined( 'ABSPATH' ) || exit;
?><!doctype html>
<html <?php language_attributes(); ?>>
<head>
	<meta charset="<?php bloginfo( 'charset' ); ?>">
	<meta name="viewport" content="width=device-width, initial-scale=1">
	<?php wp_head(); ?>
</head>
<body <?php body_class(); ?>>
<?php wp_body_open(); ?>
<a class="skip-link" href="#primary"><?php esc_html_e( 'Aller au contenu', 'vilaine-cycles' ); ?></a>
<div class="announcement">
	<p><?php esc_html_e( 'Vélos, atelier et conseils au bord de la Vilaine, à Rennes.', 'vilaine-cycles' ); ?></p>
</div>
<header class="site-header">
	<div class="container header-main">
		<a class="brand-link" href="<?php echo esc_url( home_url( '/' ) ); ?>" rel="home" aria-label="<?php esc_attr_e( 'Vilaine Cycles, accueil', 'vilaine-cycles' ); ?>">
			<svg class="brand-mark" viewBox="0 0 64 64" aria-hidden="true" focusable="false">
				<g fill="none" stroke="#1E3A4C" stroke-linecap="round" stroke-linejoin="round" stroke-width="3">
					<circle cx="14" cy="34" r="10"></circle>
					<circle cx="48" cy="34" r="10"></circle>
					<path d="M14 34h14l-5-15h19l6 15M23 19l5 15 15-15M21 17h8"></path>
				</g>
				<path d="M5 53q7-6 14 0t14 0t14 0t14 0" fill="none" stroke="#3A7D6B" stroke-linecap="round" stroke-width="3"></path>
				<path d="M19 17h10" stroke="#F2994A" stroke-linecap="round" stroke-width="3"></path>
			</svg>
			<span class="brand-name">Vilaine <span>Cycles</span></span>
		</a>

		<div class="header-tools">
			<form class="product-search" role="search" method="get" action="<?php echo esc_url( home_url( '/' ) ); ?>">
				<label class="screen-reader-text" for="product-search"><?php esc_html_e( 'Rechercher un produit', 'vilaine-cycles' ); ?></label>
				<input id="product-search" type="search" name="s" placeholder="<?php esc_attr_e( 'Un vélo, un accessoire…', 'vilaine-cycles' ); ?>">
				<?php if ( class_exists( 'WooCommerce' ) ) : ?>
					<input type="hidden" name="post_type" value="product">
				<?php endif; ?>
				<button type="submit" aria-label="<?php esc_attr_e( 'Lancer la recherche', 'vilaine-cycles' ); ?>">
					<svg class="icon" viewBox="0 0 24 24" fill="none" aria-hidden="true"><circle cx="10.8" cy="10.8" r="6.8" stroke="currentColor" stroke-width="1.8"></circle><path d="m16 16 5 5" stroke="currentColor" stroke-width="1.8" stroke-linecap="round"></path></svg>
				</button>
			</form>
			<?php if ( function_exists( 'wc_get_cart_url' ) ) : ?>
				<?php $cart_count = WC()->cart ? WC()->cart->get_cart_contents_count() : 0; ?>
				<a class="cart-link" href="<?php echo esc_url( wc_get_cart_url() ); ?>">
					<svg class="icon" viewBox="0 0 24 24" fill="none" aria-hidden="true"><path d="M3 4h2l2.2 11.1a2 2 0 0 0 2 1.6h8.5a2 2 0 0 0 1.9-1.4L21 8H6" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"></path><circle cx="10" cy="20" r="1" fill="currentColor"></circle><circle cx="18" cy="20" r="1" fill="currentColor"></circle></svg>
					<span class="screen-reader-text"><?php esc_html_e( 'Voir le panier', 'vilaine-cycles' ); ?></span>
					<span class="cart-count"><?php echo esc_html( (string) $cart_count ); ?></span>
				</a>
				<a class="account-link" href="<?php echo esc_url( wc_get_page_permalink( 'myaccount' ) ); ?>">
					<svg class="icon" viewBox="0 0 24 24" fill="none" aria-hidden="true"><circle cx="12" cy="8" r="4" stroke="currentColor" stroke-width="1.8"></circle><path d="M4.5 20a7.5 7.5 0 0 1 15 0" stroke="currentColor" stroke-width="1.8" stroke-linecap="round"></path></svg>
					<span class="account-label"><?php esc_html_e( 'Mon compte', 'vilaine-cycles' ); ?></span>
				</a>
			<?php endif; ?>
		</div>
	</div>

	<nav class="primary-navigation" aria-label="<?php esc_attr_e( 'Navigation principale', 'vilaine-cycles' ); ?>">
		<div class="container">
			<?php
			wp_nav_menu(
				array(
					'theme_location' => 'primary',
					'container'      => false,
					'menu_class'     => 'menu',
					'fallback_cb'    => 'vilaine_cycles_primary_menu_fallback',
				)
			);
			?>
		</div>
	</nav>
</header>
