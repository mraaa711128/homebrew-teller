# Documentation: https://docs.brew.sh/Formula-Cookbook
#                https://rubydoc.brew.sh/Formula
# PLEASE REMOVE ALL GENERATED COMMENTS BEFORE SUBMITTING YOUR PULL REQUEST!
class TellerAT156 < Formula
  desc "Cloud native secrets management for developers - never leave your command line for secrets."
  homepage "https://github.com/tellerops/teller"
  version "1.5.6"
  license "Apache-2.0"

  keg_only :versioned_formula
  conflicts_with "teller", because: "both install a `teller` binary"

  # depends_on "cmake" => :build

  # Additional dependency
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/tellerops/teller/releases/download/v1.5.6/teller_1.5.6_Darwin_arm64.tar.gz"
      sha256 "fddeec76ebe4517bcbdba27aaebef2ad3c69cd7d1c8868f9222bf7dfadd627e7"
    else
      url "https://github.com/tellerops/teller/releases/download/v1.5.6/teller_1.5.6_Darwin_x86_64.tar.gz"
      sha256 "00489af0ca4edd8a62e1d465e3c02fb4dafc6495f3abf2d96c6a2f4c561b5dd4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/tellerops/teller/releases/download/v1.5.6/teller_1.5.6_Linux_arm64.tar.gz"
      sha256 "5f4d00a4126df6e875dedb81669ec71e1002b9f7b088fd1758261f03a67da679"
    elsif Hardware::CPU.intel?
      url "https://github.com/tellerops/teller/releases/download/v1.5.6/teller_1.5.6_Linux_x86_64.tar.gz"
      sha256 "5724f50ec15f091c7e8557b212f5216c493bee30e47af54ae5430ae32ddeee14"
    else
      odie "Unsupported Linux architecture for this formula"
    end
  end

  def install
    # Remove unrecognized options if they cause configure to fail
    # https://rubydoc.brew.sh/Formula.html#std_configure_args-instance_method
    # system "./configure", "--disable-silent-rules", *std_configure_args
    # system "cmake", "-S", ".", "-B", "build", *std_cmake_args
    bin.install "teller"
  end

  test do
    # `test do` will create, run in and delete a temporary directory.
    #
    # This test will fail and we won't accept that! For Homebrew/homebrew-core
    # this will need to be a test that verifies the functionality of the
    # software. Run the test with `brew test teller@1.5.6`. Options passed
    # to `brew install` such as `--HEAD` also need to be provided to `brew test`.
    #
    # The installed folder is not in the path, so use the entire path to any
    # executables being tested: `system bin/"program", "do", "something"`.
    # system "false"
    assert_match "1.5.6", shell_output("#{bin}/teller --version")
  end
end
