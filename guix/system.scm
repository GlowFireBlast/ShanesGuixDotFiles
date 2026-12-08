
(use-modules (gnu))
(use-modules (gnu services dbus))
(use-modules (nongnu packages linux)
(nongnu packages firmware)
(nongnu system linux-initrd))

(use-service-modules cups desktop networking ssh)

;; doxxed
(operating-system
  (kernel linux)
  (firmware (cons* amdgpu-firmware %base-firmware))
  (locale "en_IE.utf8")
  (timezone "Europe/Dublin")
  (keyboard-layout (keyboard-layout "gb"))
  (host-name "ShaneGuix")

  ;; the grehanator
  (users (cons* (user-account
                  (name "shane")
                  (comment "shane")
                  (group "users")
                  (home-directory "/home/shane")
                  (supplementary-groups '("wheel" "netdev" "audio" "video")))
                  %base-user-accounts))


  ;; Packages
  (packages (append (map specification->package
			 '(;;niri base shite
			   "niri"
			   "kitty"
			   "fuzzel"
			   "swaybg"

			   ;; cli apps
			   "vim"
			   "ffmpeg"
			   "fastfetch"
			   "btop"

			   ;; gui apps
			   "flatpak"
			   "qbittorrent"
			   "obs"
			   "vlc"
			   "pavucontrol"
			   "gimp"
			   "geeqie"
			   "libreoffice"

			   ;; services
			   "obs-pipewire-audio-capture"
			   "xdg-desktop-portal"
			   "xdg-desktop-portal-gtk"
			   "wl-clipboard"
			   "xwayland-satellite"
			   "nss-certs"
			   "fuse"

         )) %base-packages))                         

  ;; SystemD :3
  (services
    (append (list
             (simple-service 'nonguix-substitutes guix-service-type
                             (guix-extension
                               (substitute-urls (list "https://substitutes.nonguix.org"))
                               (authorized-keys (list (local-file "/etc/guix/nonguix-signing-key.pub")))))

		;;(service openssh-service-type)
		(service elogind-service-type)
		(service dbus-root-service-type)
		(service dhcpcd-service-type)
		(service polkit-service-type))
		%base-services))

  ;; grubhub
  (bootloader (bootloader-configuration
        	(bootloader grub-efi-bootloader)
        	(targets (list "/boot/efi"))
                (keyboard-layout keyboard-layout)))

  ;; fstab
  (file-systems (cons* (file-system
                         (mount-point "/boot/efi")
                         (device "/dev/sda1")
                         (type "vfat"))
               (file-system
                         (mount-point "/home")
                         (device "/dev/sda2")
                         (type "ext4"))
               (file-system
                         (mount-point "/")
                         (device "/dev/sda3")
                         (type "ext4")) %base-file-systems)))
