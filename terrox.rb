# frozen_string_literal: true

class Terrox < Formula
  desc "Interactive Terraform and OpenTofu workbench"
  homepage "https://github.com/terramono/terrox"
  url "https://github.com/terramono/terrox.git",
      using:    :git,
      tag:      "v0.4.0",
      revision: "4d7d013b719ddfb053cb5ad212a63db525944566"
  version "0.4.0"
  license "MIT"
  head "https://github.com/terramono/terrox.git", branch: "main"

  depends_on "rust" => :build
  depends_on "opentofu"

  def install
    system "cargo", "install", *std_cargo_args
    generate_completions_from_executable(bin/"terrox", "completions")
  end

  test do
    assert_match(/terrox \d+\.\d+\.\d+/, shell_output("#{bin}/terrox --version"))
  end
end
