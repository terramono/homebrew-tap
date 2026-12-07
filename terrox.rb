# frozen_string_literal: true

class Terrox < Formula
  desc "Interactive Terraform and OpenTofu workbench"
  homepage "https://github.com/terramono/terrox"
  version "0.3.0"
  license "MIT"

  head do
    url "https://github.com/terramono/terrox.git", branch: "main"
    depends_on "rust" => :build
  end

  on_macos do
    on_arm do
      url "https://github.com/terramono/terrox/releases/download/v0.3.0/terrox_0.3.0_darwin_arm64.tar.gz"
      sha256 "8239054a72c7ba2b4b3b6f2965c4c1833712659076e70037854e6345b0b4282f"
    end
    on_intel do
      url "https://github.com/terramono/terrox/releases/download/v0.3.0/terrox_0.3.0_darwin_amd64.tar.gz"
      sha256 "ac55a58d07ebf81a6f16553baecb782cf0db94e144c8e5c145cca1bb2152ec53"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/terramono/terrox/releases/download/v0.3.0/terrox_0.3.0_linux_arm64.tar.gz"
      sha256 "6dbc2eac0a118c44eeb53a9b099a43800403036dc88189889d2b3e90ace86912"
    end
    on_intel do
      url "https://github.com/terramono/terrox/releases/download/v0.3.0/terrox_0.3.0_linux_amd64.tar.gz"
      sha256 "faf1dbefc8332c0a9a2d6d105a6f570fbd1bebdf6f7dd2f9a040db6cb92451e8"
    end
  end

  def install
    if build.head?
      system "cargo", "install", *std_cargo_args
    else
      bin.install "terrox"
    end

    generate_completions_from_executable(bin/"terrox", "completions") if build.head?
  end

  test do
    assert_match(/\d+\.\d+\.\d+/, shell_output("#{bin}/terrox --version"))
  end
end
