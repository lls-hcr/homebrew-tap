cask "kidsafe" do
  # Toujours la dernière version publiée sur GitHub : ce fichier n'a jamais besoin d'être mis à jour.
  # KidSafe se met à jour tout seul (auto_updates), Homebrew ne s'en occupe donc pas.
  version :latest
  sha256 :no_check

  url "https://github.com/lls-hcr/kidsafe/releases/latest/download/KidSafe.dmg",
      verified: "github.com/lls-hcr/kidsafe/"
  name "KidSafe"
  desc "Free parental control built on Privoxy"
  homepage "https://mizuki.ch/documentation/kidsafe/"

  auto_updates true
  depends_on macos: :sonoma

  app "KidSafe.app"

  # Quitter KidSafe retire d'abord le proxy système, puis arrête Privoxy : la connexion n'est jamais coupée.
  uninstall quit: "app.kidsafe.KidSafe"

  zap trash: [
    "~/Library/Application Support/KidSafe",
    "~/Library/Preferences/app.kidsafe.KidSafe.plist",
  ]

  caveats <<~EOS
    KidSafe is not yet notarized by Apple. On first launch, open
    System Settings > Privacy & Security and click "Open Anyway".

    To remove every setting, use KidSafe > Settings > General >
    "Uninstall KidSafe…", or run: brew uninstall --zap --cask kidsafe
  EOS
end
