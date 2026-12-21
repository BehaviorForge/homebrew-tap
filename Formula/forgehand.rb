class Forgehand < Formula
  include Language::Python::Virtualenv

  desc "Inspect local iOS, Android and Godot development tools and projects"
  homepage "https://github.com/BehaviorForge/forgehand"
  url "https://github.com/BehaviorForge/forgehand/releases/download/v0.1.0/forgehand-0.1.0-py3-none-any.whl",
      using: :nounzip
  version "0.1.0"
  sha256 "301b9f21a424671ba195029a4706bc423471001429c8ef1c988c91288a8a4fc1"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on "python@3.14"

  def install
    venv = virtualenv_create(libexec, "python3.14", system_site_packages: false)
    venv.pip_install_and_link buildpath/"forgehand-#{version}-py3-none-any.whl"
  end

  test do
    assert_equal "ForgeHand #{version}", shell_output("#{bin}/forgehand --version").strip
    (testpath/"project.godot").write("")
    report = JSON.parse(shell_output("#{bin}/forgehand inspect --json"))
    assert_equal "godot", report.fetch("markers").fetch("project.godot")
  end
end
