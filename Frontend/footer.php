<?php
/**
 * Site footer.
 *
 * @package Vilaine_Cycles
 */

defined( 'ABSPATH' ) || exit;
?>
<footer class="site-footer">
	<div class="container">
		<div class="footer-main">
			<div>
				<a class="brand-link" href="<?php echo esc_url( home_url( '/' ) ); ?>" rel="home">
					<svg class="brand-mark" viewBox="0 0 64 64" aria-hidden="true" focusable="false">
						<g fill="none" stroke="#FAF8F4" stroke-linecap="round" stroke-linejoin="round" stroke-width="3">
							<circle cx="14" cy="34" r="10"></circle>
							<circle cx="48" cy="34" r="10"></circle>
							<path d="M14 34h14l-5-15h19l6 15M23 19l5 15 15-15M21 17h8"></path>
						</g>
						<path d="M5 53q7-6 14 0t14 0t14 0t14 0" fill="none" stroke="#9BD1BD" stroke-linecap="round" stroke-width="3"></path>
					</svg>
					<span class="brand-name">Vilaine <span>Cycles</span></span>
				</a>
				<p><?php esc_html_e( 'Des vélos choisis pour la ville, les chemins et les belles balades. Retrouvez-nous au bord de la Vilaine, à Rennes.', 'vilaine-cycles' ); ?></p>
			</div>
			<div>
				<h2><?php esc_html_e( 'Le magasin', 'vilaine-cycles' ); ?></h2>
				<p><?php esc_html_e( '12 quai de la Vilaine', 'vilaine-cycles' ); ?><br><?php esc_html_e( '35000 Rennes', 'vilaine-cycles' ); ?></p>
				<a href="https://www.openstreetmap.org/search?query=12%20quai%20de%20la%20Vilaine%2C%20Rennes" target="_blank" rel="noopener noreferrer"><?php esc_html_e( 'Nous trouver', 'vilaine-cycles' ); ?></a>
			</div>
			<div>
				<h2><?php esc_html_e( 'À votre service', 'vilaine-cycles' ); ?></h2>
				<?php
				wp_nav_menu(
					array(
						'theme_location' => 'footer',
						'container'      => false,
						'menu_class'     => 'footer-links',
						'fallback_cb'    => 'vilaine_cycles_footer_menu_fallback',
					)
				);
				?>
				<p><?php esc_html_e( 'Une question ? Rendez-vous en magasin pour un conseil personnalisé.', 'vilaine-cycles' ); ?></p>
			</div>
		</div>
		<div class="footer-bottom">
			<span>&copy; <?php echo esc_html( gmdate( 'Y' ) ); ?> <?php esc_html_e( 'Vilaine Cycles', 'vilaine-cycles' ); ?></span>
			<span><?php esc_html_e( 'Rennes, au fil de la Vilaine.', 'vilaine-cycles' ); ?></span>
		</div>
	</div>
</footer>
<?php wp_footer(); ?>
</body>
</html>
