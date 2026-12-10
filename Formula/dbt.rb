class Dbt < Formula
  desc "Build analytics the way engineers build applications"
  homepage "https://getdbt.com"
  version "2.0.19"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://public.cdn.getdbt.com/fs/cli/fs-v2.0.19-aarch64-apple-darwin.tar.gz"
      sha256 "74c9b18f4757fc7ade45400545160a83ad458259800a5966902224232eda6700"
    end
    on_intel do
      url "https://public.cdn.getdbt.com/fs/cli/fs-v2.0.19-x86_64-apple-darwin.tar.gz"
      sha256 "03a181ff1bc94910778ecc2a8a81c6e38311e7d13efa530a45300569b289debb"
    end
  end

  on_linux do
    on_arm do
      url "https://public.cdn.getdbt.com/fs/cli/fs-v2.0.19-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e41447c8ed59c1875afd4dee9adde023ddca6d1a6eae014927d21c70924a6a6d"
    end
    on_intel do
      url "https://public.cdn.getdbt.com/fs/cli/fs-v2.0.19-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a4b5ef2f4c474054b5bf99ae4541aedbd13c3b261061777c82b66c8237e84e9c"
    end
  end

  conflicts_with "dbt-core", because: "both formulas install the `dbt` binary"

  def install
    bin.install "dbt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dbt --version")
  end
end
