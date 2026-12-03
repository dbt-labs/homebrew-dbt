class DbtCore < Formula
  desc "Build analytics the way engineers build applications"
  homepage "https://getdbt.com"
  version "2.0.15"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/dbt-labs/dbt-core/releases/download/v2.0.15/dbt-core-2.0.15-aarch64-apple-darwin.tar.gz"
      sha256 "f26d28a458c85a5a3680449e1cdab84fe5146aa454f17776d6451b7ce3b3f293"
    end
    on_intel do
      url "https://github.com/dbt-labs/dbt-core/releases/download/v2.0.15/dbt-core-2.0.15-x86_64-apple-darwin.tar.gz"
      sha256 "2efff8b4d5c7899c1fb202f56a666304f9c2d0462264a139f38fc8f60f2e4f4f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dbt-labs/dbt-core/releases/download/v2.0.15/dbt-core-2.0.15-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4f19648b2b74ac54af3108826834b13c129b2aba946f007452f521e5cf3a3e6b"
    end
    on_intel do
      url "https://github.com/dbt-labs/dbt-core/releases/download/v2.0.15/dbt-core-2.0.15-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0c27494f3d8e0c9aa8cc5ab6d1329503fff5d9ac3f4478d8e119b8409225f0c2"
    end
  end

  conflicts_with "dbt", because: "both formulas install the `dbt` binary"

  def install
    bin.install "dbt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dbt --version")
  end
end
