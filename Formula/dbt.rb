class Dbt < Formula
  desc "Build analytics the way engineers build applications"
  homepage "https://getdbt.com"
  version "2.0.20"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://public.cdn.getdbt.com/fs/cli/fs-v2.0.20-aarch64-apple-darwin.tar.gz"
      sha256 "d463a0fb861f190f2545ae8f0ee5890ea220d75f85c030961667c7577a5364af"
    end
    on_intel do
      url "https://public.cdn.getdbt.com/fs/cli/fs-v2.0.20-x86_64-apple-darwin.tar.gz"
      sha256 "331ba7013857a83336a92a43832e4acaffd26b70b20af8f19d19737175a59314"
    end
  end

  on_linux do
    on_arm do
      url "https://public.cdn.getdbt.com/fs/cli/fs-v2.0.20-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bfe36c5621cf2bf56ed5c2f0010af697c44ce24f9230cf83b5afe2e7c5462997"
    end
    on_intel do
      url "https://public.cdn.getdbt.com/fs/cli/fs-v2.0.20-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2892431b149fa8cf5244d14bc4d2bcb42652e0f33551a22c1ad937c0bf05cca4"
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
