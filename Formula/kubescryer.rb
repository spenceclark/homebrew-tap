class Kubescryer < Formula
  include Language::Python::Virtualenv

  desc "Ask about your Kubernetes cluster and get an interactive visual answer"
  homepage "https://github.com/spenceclark/kube-scryer"
  url "https://files.pythonhosted.org/packages/df/f3/1d2afc10a48171c259b44520865644bfa175f27905cd98bee52ce9f0c6de/kubescryer-0.2.0.tar.gz"
  sha256 "f174cf74f175e8a2914d188b1809ca0ed8ec6a716012d676980d98e0fd9caf17"
  license "Apache-2.0"

  depends_on "uv" => :build
  depends_on "python@3.14"

  # Compiled Python packages have no room for the longer paths Homebrew would write into them.
  preserve_rpath

  def install
    virtualenv_create(libexec, "python3.14")
    ENV["UV_PROJECT_ENVIRONMENT"] = libexec
    ENV["UV_PYTHON_DOWNLOADS"] = "never"
    ENV["UV_CACHE_DIR"] = buildpath/"uv-cache"
    # The versions in the package's uv.lock, each checked against its sha256.
    system "uv", "sync", "--frozen", "--no-dev", "--no-editable"
    bin.install_symlink libexec/"bin/kubescryer"
  end

  test do
    assert_match "clusters", shell_output("#{bin}/kubescryer --help")
  end
end
