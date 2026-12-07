<?php
/**
 * Not found template.
 *
 * @package Vilaine_Cycles
 */

defined( 'ABSPATH' ) || exit;

get_header();
?>
<main id="primary" class="site-main">
	<section class="container error-404">
		<p class="eyebrow"><?php esc_html_e( 'Oups, cette route est fermée', 'vilaine-cycles' ); ?></p>
		<h1><?php esc_html_e( 'Page introuvable', 'vilaine-cycles' ); ?></h1>
		<p><?php esc_html_e( 'Le lien a peut-être changé. Retrouvez nos vélos ou revenez à l’accueil.', 'vilaine-cycles' ); ?></p>
		<a class="button" href="<?php echo esc_url( home_url( '/' ) ); ?>"><?php esc_html_e( 'Retour à l’accueil', 'vilaine-cycles' ); ?></a>
		<a class="button button--outline" href="<?php echo esc_url( vilaine_cycles_shop_url() ); ?>"><?php esc_html_e( 'Voir la boutique', 'vilaine-cycles' ); ?></a>
	</section>
</main>
<?php
get_footer();
