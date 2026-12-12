# frozen_string_literal: true

class Terrox < Formula
  desc "Interactive Terraform and OpenTofu workbench"
  homepage "https://github.com/terramono/terrox"
  url "https://github.com/terramono/terrox.git",
      using:    :git,
      tag:      "v0.5.0",
      revision: "7e24db23de97a87df327498b3644990b437619f6"
  version "0.5.0"
  license "MIT"
  head "https://github.com/terramono/terrox.git", branch: "main"

  depends_on "rust" => :build
  depends_on "opentofu"

  def install
    system "cargo", "install", *std_cargo_args
    generate_completions_from_executable(bin/"terrox", "completions")
  end

  test do
    assert_equal "terrox #{version}", shell_output("#{bin}/terrox --version").strip unless build.head?
    assert_operator (bash_completion/"terrox").size, :>, 0
    assert_operator (fish_completion/"terrox.fish").size, :>, 0
    assert_operator (zsh_completion/"_terrox").size, :>, 0

    ENV["TERROX_TF_BINARY"] = (Formula["opentofu"].opt_bin/"tofu").to_s
    (testpath/"main.tf").write('resource "terraform_data" "example" {}')
    system bin/"terrox", "init"
    plan = JSON.parse(shell_output("#{bin}/terrox plan --json"))
    assert_equal 1, plan.dig("summary", "create")
  end
end
