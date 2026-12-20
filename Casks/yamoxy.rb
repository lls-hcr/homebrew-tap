cask "yamoxy" do
  # Toujours la dernière version publiée sur GitHub : ce fichier n'a jamais besoin d'être mis à jour.
  # Yamoxy se met à jour tout seul (auto_updates), Homebrew ne s'en occupe donc pas.
  version :latest
  sha256 :no_check

  url "https://github.com/lls-hcr/yamoxy/releases/latest/download/Yamoxy.dmg"
  name "Yamoxy"
  name "KidSafe"
  desc "Free parental control built on Privoxy (formerly KidSafe)"
  homepage "https://mizuki.ch/documentation/yamoxy/"

  auto_updates true
  depends_on macos: :sonoma

  app "Yamoxy.app"

  # Depuis la 0.10, un service système filtre tous les comptes : quitter l'app ne retire plus le filtre.
  # La vraie désinstallation se fait depuis l'app (voir caveats). Si l'app est supprimée sans cela, le
  # service (0.10.1 et suivantes) retire de lui-même le proxy du Mac au bout d'une minute et se met en veille.
  # Ne pas ajouter « launchctl: » ici : arrêter le service d'un coup laisserait le proxy du Mac pointer
  # vers un filtre arrêté, donc plus d'internet dans les navigateurs.
  uninstall quit: "app.kidsafe.KidSafe"

  zap trash: [
    "~/Library/Application Support/Yamoxy",
    "~/Library/Application Support/KidSafe",
    "~/Library/Preferences/app.kidsafe.KidSafe.plist",
  ]

  caveats <<~EOS
    Yamoxy protects every account of the Mac through a system service.
    To uninstall, first use Yamoxy > Settings > General > "Uninstall Yamoxy…"
    (it removes the service and the Mac's proxy setting), then run:
      brew uninstall --zap --cask yamoxy
  EOS
end
