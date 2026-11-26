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

  # Quitter Yamoxy retire d'abord le proxy système ; Privoxy reste en simple relais (sans filtrer)
  # jusqu'à la fin de la session, pour que les apps ouvertes gardent leur connexion.
  uninstall quit: "app.kidsafe.KidSafe"

  zap trash: [
    "~/Library/Application Support/Yamoxy",
    "~/Library/Application Support/KidSafe",
    "~/Library/Preferences/app.kidsafe.KidSafe.plist",
  ]

  caveats <<~EOS
    To remove every setting, use Yamoxy > Settings > General >
    "Uninstall Yamoxy…", or run: brew uninstall --zap --cask yamoxy
  EOS
end
