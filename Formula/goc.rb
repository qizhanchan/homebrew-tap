class Goc < Formula
  desc "Systems language with Go-style syntax, ownership and C/C++ interop"
  homepage "https://github.com/qizhanchan/goc"
  url "https://github.com/qizhanchan/goc/releases/download/v0.1.4/goc-v0.1.4-darwin-arm64.tar.gz"
  version "0.1.4"
  sha256 "339d13d2daacb9c763eac1a4fb484bacb745af560ff563842c8c15022baff696"
  license "Apache-2.0" => { with: "LLVM-exception" }

  depends_on arch: :arm64
  depends_on "llvm@22"
  depends_on macos: :sequoia
  depends_on "pkgconf"

  def install
    libexec.install Dir["*"]
    # goc looks for its standard library above its own path, so it is started
    # through a script and not through a link.
    bin.write_exec_script libexec/"bin/goc"
  end

  test do
    (testpath/"hello.goc").write <<~GOC
      package main

      import "fmt"

      func main() {
      	fmt.Println("hello from goc")
      }
    GOC
    system bin/"goc", "build", "-o", "hello", "hello.goc"
    assert_equal "hello from goc\n", shell_output("./hello")
  end
end
