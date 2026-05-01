;;; core-network.el --- Network and package connection tweaks -*- lexical-binding: t; -*-

;;; Commentary:
;; This file contains Emacs network-related configuration, such as
;; HTTP/URL timeouts, proxy settings, and GnuTLS algorithm priorities.
;; These settings help improve reliability when downloading packages
;; or using network-based Emacs features.

;;; Code:

;; Declare variables to avoid free-variable warnings
(defvar url-queue-timeout)
(defvar url-http-response-timeout)
(defvar url-http-attempt-keepalives)
(defvar url-http-proxy-locales)
(defvar gnutls-algorithm-priority)

;; URL and HTTP settings
(setq url-queue-timeout 30
      url-http-response-timeout 30
      url-http-attempt-keepalives nil
      url-http-proxy-locales nil)

;; GnuTLS security settings
(setq gnutls-algorithm-priority "NORMAL:-VERS-TLS1.3")

(provide 'core-network)

;;; core-network.el ends here
