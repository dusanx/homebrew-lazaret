class Lazaret < Formula
  desc "Sandbox for coding agents: a small Linux VM with controlled network and files"
  homepage "https://github.com/dusanx/lazaret"
  url "https://github.com/dusanx/lazaret/releases/download/v0.3.0/lazaret-aarch64-macos"
  sha256 "b97a0fc9c4e98f2a33c8f69eee9ef833f0fedb78b9c933c4d432e09ba05e2a71"
  license any_of: ["Apache-2.0", "MIT"]

  depends_on arch: :arm64
  depends_on :macos
  on_macos do
    depends_on macos: :ventura
  end

  resource "licenses" do
    url "https://github.com/dusanx/lazaret/releases/download/v0.3.0/lazaret-aarch64-macos-licenses.txt"
    sha256 "fabb7438be6609f7b88c99ffb59c26b67ac1b2a59caa846758e2ee02ef6eabdf"
  end

  def install
    bin.install "lazaret-aarch64-macos" => "lazaret"
    resource("licenses").stage { doc.install "lazaret-aarch64-macos-licenses.txt" }
  end

  def caveats
    <<~EOS
      Run `lazaret setup` once: it downloads the kernel and the base image.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lazaret --version")
  end
end
