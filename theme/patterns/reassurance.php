<?php
/**
 * Title: Réassurance (livraison, retours, paiement)
 * Slug: vilaine-cycles/reassurance
 * Categories: vilaine-cycles
 * Description: Three customer promises: free delivery from 50 euros, 14-day returns, secure payment.
 * Keywords: réassurance, livraison, retours, paiement
 *
 * Figures match the sales rules (scripts/setup-vente.sh: free Colissimo from
 * 50 euros incl. VAT) and the 14-day withdrawal period of the CGV.
 *
 * @package vilaine-cycles
 */

declare( strict_types=1 );
?>
<!-- wp:group {"tagName":"section","align":"wide","style":{"spacing":{"blockGap":"var:preset|spacing|30"}},"layout":{"type":"default"}} -->
<section class="wp-block-group alignwide">
	<!-- wp:heading {"level":2} -->
	<h2 class="wp-block-heading">Nos engagements</h2>
	<!-- /wp:heading -->

	<!-- wp:columns {"style":{"spacing":{"blockGap":{"left":"var:preset|spacing|30","top":"var:preset|spacing|30"}}}} -->
	<div class="wp-block-columns">
		<!-- wp:column -->
		<div class="wp-block-column">
			<!-- wp:group {"className":"is-style-vc-card","style":{"spacing":{"blockGap":"0.5rem"}},"layout":{"type":"default"}} -->
			<div class="wp-block-group is-style-vc-card">
				<!-- wp:heading {"level":3} -->
				<h3 class="wp-block-heading">Livraison offerte dès 50 €</h3>
				<!-- /wp:heading -->

				<!-- wp:paragraph -->
				<p>Colissimo offert en France dès 50 € d’achat, livré chez vous.</p>
				<!-- /wp:paragraph -->
			</div>
			<!-- /wp:group -->
		</div>
		<!-- /wp:column -->

		<!-- wp:column -->
		<div class="wp-block-column">
			<!-- wp:group {"className":"is-style-vc-card","style":{"spacing":{"blockGap":"0.5rem"}},"layout":{"type":"default"}} -->
			<div class="wp-block-group is-style-vc-card">
				<!-- wp:heading {"level":3} -->
				<h3 class="wp-block-heading">14 jours pour changer d’avis</h3>
				<!-- /wp:heading -->

				<!-- wp:paragraph -->
				<p>Vous disposez de 14 jours pour nous retourner un article, comme le prévoient nos conditions générales de vente.</p>
				<!-- /wp:paragraph -->
			</div>
			<!-- /wp:group -->
		</div>
		<!-- /wp:column -->

		<!-- wp:column -->
		<div class="wp-block-column">
			<!-- wp:group {"className":"is-style-vc-card","style":{"spacing":{"blockGap":"0.5rem"}},"layout":{"type":"default"}} -->
			<div class="wp-block-group is-style-vc-card">
				<!-- wp:heading {"level":3} -->
				<h3 class="wp-block-heading">Paiement sécurisé</h3>
				<!-- /wp:heading -->

				<!-- wp:paragraph -->
				<p>Carte bancaire par une connexion chiffrée, ou virement bancaire si vous préférez.</p>
				<!-- /wp:paragraph -->
			</div>
			<!-- /wp:group -->
		</div>
		<!-- /wp:column -->
	</div>
	<!-- /wp:columns -->
</section>
<!-- /wp:group -->
