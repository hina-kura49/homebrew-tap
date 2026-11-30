class Acrun < Formula
  desc "Fetch AtCoder samples, test your solution locally, and get ready to submit"
  homepage "https://hina-kura49.github.io/acrun/"
  version "1.0.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/hina-kura49/acrun/releases/download/v1.0.0/acrun-aarch64-apple-darwin.tar.xz"
      sha256 "f2998a0aefa8ed44647a718891e706407c7aaa99166b7558a0bd7fd7ca9e723b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/hina-kura49/acrun/releases/download/v1.0.0/acrun-x86_64-apple-darwin.tar.xz"
      sha256 "e40300888a25bddb21162b3a94ab906f86e8a8e319af89aafd991e0006b3af68"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/hina-kura49/acrun/releases/download/v1.0.0/acrun-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "112bf81cf6c80bf5bb45a0ad6f1f39d1c5b19538b66318734548e2f01c064164"
    end
    if Hardware::CPU.intel?
      url "https://github.com/hina-kura49/acrun/releases/download/v1.0.0/acrun-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "bc72ce881f523baa2f2e5bad81735e58585ca3dc3c2ff13c27ef4f8587a13948"
    end
  end
  license any_of: ["MIT", "Apache-2.0"]

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-pc-windows-gnu":     {},
    "x86_64-unknown-linux-gnu":  {},
  }.freeze

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "acrun"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "acrun"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "acrun"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "acrun"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
