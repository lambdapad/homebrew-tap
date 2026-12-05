cask "lambdapad" do
  version "0.13.0"
  sha256 "040f82e41d9baf7a6340cbf86bbf2d993de2ff779d90973f6ca4adb3c42fe35d"

  url "https://github.com/lambdapad/lambdapad/releases/download/#{version}/lpad-#{version}.tar.gz"
  name "Lambdapad"
  desc "Static website generator using Elixir or Erlang"
  homepage "https://lambdapad.com"

  depends_on formula: "erlang"

  binary "lpad"
end
