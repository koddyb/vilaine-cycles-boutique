<?php
/**
 * Title: Bannière d'accueil
 * Slug: vilaine-cycles/hero
 * Categories: vilaine-cycles, banner
 * Description: Slate banner with the main heading and a call to action to the shop.
 * Keywords: hero, bannière, accueil
 *
 * @package vilaine-cycles
 */

declare( strict_types=1 );

$vc_shop_url  = vilaine_cycles_shop_url();
$vc_bikes_url = vilaine_cycles_category_url( 'velos' );
?>
<!-- wp:group {"tagName":"section","align":"full","className":"is-style-vc-slate","style":{"spacing":{"padding":{"top":"var:preset|spacing|70","bottom":"var:preset|spacing|70","left":"var:preset|spacing|40","right":"var:preset|spacing|40"},"margin":{"top":"0","bottom":"0"}}},"layout":{"type":"constrained"}} -->
<section class="wp-block-group alignfull is-style-vc-slate" style="margin-top:0;margin-bottom:0;padding-top:var(--wp--preset--spacing--70);padding-right:var(--wp--preset--spacing--40);padding-bottom:var(--wp--preset--spacing--70);padding-left:var(--wp--preset--spacing--40)">
	<!-- wp:group {"align":"wide","layout":{"type":"constrained","contentSize":"720px","justifyContent":"left"}} -->
	<div class="wp-block-group alignwide">
		<!-- wp:paragraph -->
		<p>Magasin et atelier vélo à Rennes</p>
		<!-- /wp:paragraph -->

		<!-- wp:heading {"level":1} -->
		<h1 class="wp-block-heading">Trouvez le vélo qui vous ressemble</h1>
		<!-- /wp:heading -->

		<!-- wp:paragraph -->
		<p>Vélos de ville, électriques et VTC choisis pour les trajets rennais. Nous les ajustons pour vous en atelier, au bord de la Vilaine.</p>
		<!-- /wp:paragraph -->

		<!-- wp:buttons {"style":{"spacing":{"margin":{"top":"var:preset|spacing|40"}}}} -->
		<div class="wp-block-buttons" style="margin-top:var(--wp--preset--spacing--40)">
			<!-- wp:button -->
			<div class="wp-block-button"><a class="wp-block-button__link wp-element-button" href="<?php echo esc_url( $vc_shop_url ); ?>">Voir la boutique</a></div>
			<!-- /wp:button -->

			<!-- wp:button {"className":"is-style-outline"} -->
			<div class="wp-block-button is-style-outline"><a class="wp-block-button__link wp-element-button" href="<?php echo esc_url( $vc_bikes_url ); ?>">Découvrir nos vélos</a></div>
			<!-- /wp:button -->
		</div>
		<!-- /wp:buttons -->
	</div>
	<!-- /wp:group -->
</section>
<!-- /wp:group -->
