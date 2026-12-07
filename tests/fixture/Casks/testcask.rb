cask "testcask" do
  version "2026.12.1"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"

  url "https://example.com/download/v#{version}/Testcask-#{version}.dmg"
  name "Testcask"
  desc "Fixture cask"
  homepage "https://example.com/"

  app "Testcask.app"
end
