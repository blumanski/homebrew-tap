class Netkill < Formula
  desc "See which apps are using your internet connection, and stop them"
  homepage "https://github.com/blumanski/netkill"
  url "https://github.com/blumanski/netkill/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "e5596c90f0672dbafbf62fe5ba8484193958a5ff7e72dfafcdf0b168723fbcfa"
  license "MIT"
  head "https://github.com/blumanski/netkill.git", branch: "main"

  depends_on "go" => :build
  depends_on :macos

  def install
    system "go", "build", *std_go_args(ldflags: "-X main.version=#{version}")
  end

  def caveats
    <<~EOS
      To get a popup when an app hogs your connection, start the watcher:
        netkill watch start
      Before uninstalling, stop it again:
        netkill watch stop
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/netkill version")
    assert_match "netkill watch start", shell_output("#{bin}/netkill help")
  end
end
