class Dbt < Formula
  desc "Build analytics the way engineers build applications"
  homepage "https://getdbt.com"
  version "2.0.18"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://public.cdn.getdbt.com/fs/cli/fs-v2.0.18-aarch64-apple-darwin.tar.gz"
      sha256 "cf5e091eb97e2fabaa457de2083ee56ca11a80376166bc6e19995e82cfd86a99"
    end
    on_intel do
      url "https://public.cdn.getdbt.com/fs/cli/fs-v2.0.18-x86_64-apple-darwin.tar.gz"
      sha256 "27108307d3f44c592690c381f1cdee722acb155a30c0243139cb83b122a81b2e"
    end
  end

  on_linux do
    on_arm do
      url "https://public.cdn.getdbt.com/fs/cli/fs-v2.0.18-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "063ee9e8b49a555856836840f2abf913732d7b1ed8e0d71d8998c4758c0785fd"
    end
    on_intel do
      url "https://public.cdn.getdbt.com/fs/cli/fs-v2.0.18-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "522d2b475d8ab2b5a23fed25bfd529c66a1b601f7db2e605def82f4827d81633"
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
