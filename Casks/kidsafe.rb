cask "kidsafe" do
  # Toujours la dernière version publiée sur GitHub : ce fichier n'a jamais besoin d'être mis à jour.
  # KidSafe se met à jour tout seul (auto_updates), Homebrew ne s'en occupe donc pas.
  version :latest
  sha256 :no_check

  url "https://github.com/lls-hcr/kidsafe/releases/latest/download/KidSafe.dmg"
  name "KidSafe"
  desc "Free parental control built on Privoxy"
  homepage "https://mizuki.ch/documentation/kidsafe/"

  auto_updates true
  depends_on macos: :sonoma

  app "KidSafe.app"

  # Quitter KidSafe retire d'abord le proxy système ; Privoxy reste en simple relais (sans filtrer)
  # jusqu'à la fin de la session, pour que les apps ouvertes gardent leur connexion.
  uninstall quit: "app.kidsafe.KidSafe"

  zap trash: [
    "~/Library/Application Support/KidSafe",
    "~/Library/Preferences/app.kidsafe.KidSafe.plist",
  ]

  caveats <<~EOS
    To remove every setting, use KidSafe > Settings > General >
    "Uninstall KidSafe…", or run: brew uninstall --zap --cask kidsafe
  EOS
end
