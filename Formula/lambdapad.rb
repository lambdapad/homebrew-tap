class Lambdapad < Formula
  desc "Static website generator using Elixir or Erlang"
  homepage "https://lambdapad.com"
  url "https://github.com/lambdapad/lambdapad/archive/refs/tags/0.13.0.tar.gz"
  sha256 "3991a93fad87522efe4f1fe39581463aaee2c137828e3d870ecad408ab49d3d2"
  license "Apache-2.0"

  depends_on "elixir" => :build
  depends_on "erlang"

  def install
    ENV["MIX_ENV"] = "prod"
    ENV["MIX_HOME"] = buildpath/".mix"
    ENV["HEX_HOME"] = buildpath/".hex"

    system "mix", "local.hex", "--force"
    system "mix", "local.rebar", "--force"
    system "mix", "deps.get"
    system "mix", "escript.build"
    bin.install "lpad"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lpad --version")
  end
end
