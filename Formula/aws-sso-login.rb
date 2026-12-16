class AwsSsoLogin < Formula
  desc "CLI that streamlines AWS SSO authentication and credentials management"
  homepage "https://github.com/witnsby/aws-sso-login"
  version "0.3.1"
  license "Apache-2.0"

  on_macos do
    on_intel do
      url "https://github.com/witnsby/aws-sso-login/releases/download/v0.3.1/aws-sso-login_darwin_amd64"
      sha256 "a7060db33ac83023de11b1101acbe01f950910dbae885c84f0e6f44c2818b9dc"
    end
    on_arm do
      url "https://github.com/witnsby/aws-sso-login/releases/download/v0.3.1/aws-sso-login_darwin_arm64"
      sha256 "147f7a956a3e4d821b88f0983dddff102f4906879f2f5ef6cd48ef3c5f60cb30"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/witnsby/aws-sso-login/releases/download/v0.3.1/aws-sso-login_linux_amd64"
      sha256 "9866157a5abc84a9ddb27c3d8febab7245ca2ac871a88c72879357fc393ded41"
    end
    on_arm do
      url "https://github.com/witnsby/aws-sso-login/releases/download/v0.3.1/aws-sso-login_linux_arm64"
      sha256 "affc21ba3498bf1c458a43db2e9a887784cbf3347e183c29e5a82f198f1c1084"
    end
  end

  def install
    bin.install File.basename(stable.url) => "aws-sso-login"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aws-sso-login version")
  end
end
