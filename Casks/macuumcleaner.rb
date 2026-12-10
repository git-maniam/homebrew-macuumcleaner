cask "macuumcleaner" do
  version "0.1.0"
  sha256 "d92e44476ae07f2e47eed33440edd183cdf48b281087f8dd7b2992500afd0d6f"

  url "https://github.com/git-maniam/MacuumCleaner/releases/download/v#{version}/MacuumCleaner-#{version}.dmg"
  name "MacuumCleaner"
  desc "Open-source Mac maintenance: cleanup, uninstaller, duplicates, disk map"
  homepage "https://github.com/git-maniam/MacuumCleaner"

  depends_on macos: ">= :ventura"

  app "MacuumCleaner.app"

  zap trash: [
    "~/Library/Preferences/io.github.git-maniam.macuumcleaner.plist",
    "~/Library/Application Support/MacuumCleaner",
  ]
end
