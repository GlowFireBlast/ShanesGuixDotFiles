
(use-modules (gnu home)
	     (gnu packages)
	     (gnu home services)
	     (gnu home services desktop)
	     (gnu home services sound)
         (guix gexp))


(home-environment
  (packages
      (map specification->package
	   '("zsh"
         "zsh-autosuggestions"
	     "papirus-icon-theme"
	     "font-nerd-jetbrains-mono"
	     "font-google-noto-sans-cjk"
	     "font-google-noto-emoji"
	     "bibata-cursor-theme")))
  (services
    (list
      (service home-dbus-service-type)
      (simple-service 'flatpak-xdg-data-dirs
        home-environment-variables-service-type
         '(("XDG_DATA_DIRS"
                   . "$HOME/.local/share/flatpak/exports/share:/var/lib/flatpak/exports/share:${XDG_DATA_DIRS}")))

      (simple-service
      'flatpak-init
      home-activation-service-type
      #~(let ((flatpaks
                '("dev.vencord.Vesktop"
                  "org.vinegarhq.Sober"
                  "org.vinegarhq.Vinegar"
                  "app.zen_browser.zen"
                  "com.github.tchx84.Flatseal")))
          (system* "/run/current-system/profile/bin/flatpak" "update")
          (for-each
           (lambda (pkg)
             (system* "/run/current-system/profile/bin/flatpak" "install" "--or-update" pkg))
           flatpaks)))

      (service home-pipewire-service-type
	       (home-pipewire-configuration
		    (enable-pulseaudio? #t))))))
