<?php
/**
 * Plugin Name: Mailpit SMTP (local only)
 * Description: Sends every WordPress e-mail to the Mailpit container so order e-mails can be checked at http://localhost:8025. Does nothing unless SMTP_HOST is defined (docker-compose.yml).
 */

if ( ! defined( 'ABSPATH' ) ) {
	exit;
}

add_action(
	'phpmailer_init',
	static function ( $phpmailer ) {
		if ( ! defined( 'SMTP_HOST' ) || 'local' !== wp_get_environment_type() ) {
			return;
		}
		$phpmailer->isSMTP();
		$phpmailer->Host     = SMTP_HOST;
		$phpmailer->Port     = defined( 'SMTP_PORT' ) ? (int) SMTP_PORT : 1025;
		$phpmailer->SMTPAuth = false;
		$phpmailer->SMTPAutoTLS = false;
	}
);

// WordPress defaults to wordpress@localhost, which PHPMailer rejects: use the site admin e-mail.
add_filter(
	'wp_mail_from',
	static function ( $from ) {
		return str_ends_with( $from, '@localhost' ) ? get_option( 'admin_email' ) : $from;
	}
);
