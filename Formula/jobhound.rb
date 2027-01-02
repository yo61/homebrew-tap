class Jobhound < Formula
  include Language::Python::Virtualenv

  desc "Action-based CLI for tracking a job hunt"
  homepage "https://github.com/yo61/jobhound"
  url "https://files.pythonhosted.org/packages/4c/a4/010eaf113f2cfbd1aff9d34658e047b0805f202d71df98f3f7e0a13dfd4d/jobhound-0.18.19.tar.gz"
  sha256 "cb65f1e0171fafbbc9e627b28b39a210d4b625d36e9aafd0090e5d8411f4b105"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/yo61/homebrew-tap/releases/download/jobhound-0.18.18"
    sha256 cellar: :any, arm64_tahoe:  "ae55661d2ed55f0bc91971bf1ae470785450c368a637efb9854e41b23ebdf0a4"
    sha256 cellar: :any, x86_64_linux: "eeb6d3f289078ddba1dacb0598dfa486a3c2e0b79f01e0ccecb64b8fea450262"
  end

  depends_on "rust" => :build # for xdg-base-dirs > uv_build > maturin
  depends_on "cryptography" => :no_linkage
  depends_on "lz4"
  depends_on "pydantic" => :no_linkage
  depends_on "python@3.14"
  depends_on "rpds-py" => :no_linkage

  # Use brewed Python C-extension packages rather than building them from
  # sdist into the venv. Three of the runtime deps need a Rust toolchain
  # to compile their sdist:
  #   - cryptography (maturin) — pulled in by mcp -> pyjwt[crypto]
  #   - pydantic-core (maturin) — pulled in by pydantic 2.x
  #   - rpds-py (maturin) — pulled in by jsonschema
  # Brew has bottled formulae for all three. cryptography also bundles
  # cffi + pycparser in its keg; pydantic also bundles pydantic-core.
  pypi_packages exclude_packages: %w[cffi cryptography pycparser pydantic pydantic-core rpds-py]

  resource "anyio" do
    url "https://files.pythonhosted.org/packages/ce/19/fa55962e25ecd5e897310590262162001f34e4e3b2f411864d1da59e66e1/anyio-4.17.0.tar.gz"
    sha256 "2515199c94f945303809de7ec0437b677bee5d6e3900542e3b2d3c437aa39a87"
  end

  resource "attrs" do
    url "https://files.pythonhosted.org/packages/66/87/815d4a9039fe91f01dfdc85910dd6abf5ff54b2c31b81b90f7f68c8a0566/attrs-26.2.0.tar.gz"
    sha256 "6e19876ece1d8bd5020d0b66478b4142e1e24ba33a98e56124f3fec104b5fcb2"
  end

  resource "browser-cookie3" do
    url "https://files.pythonhosted.org/packages/e0/e1/652adea0ce25948e613ef78294c8ceaf4b32844aae00680d3a1712dde444/browser_cookie3-0.20.1.tar.gz"
    sha256 "6d8d0744bf42a5327c951bdbcf77741db3455b8b4e840e18bab266d598368a12"
  end

  resource "certifi" do
    url "https://files.pythonhosted.org/packages/51/33/4cd27639502f010084bcef7a2036391dd637439901341ce1a530f36f6e51/certifi-2026.11.20.tar.gz"
    sha256 "af1cb240a8133f105aa52684a3a3258339d7f2fd0bd4e2812698ff5cf5588c4e"
  end

  resource "click" do
    url "https://files.pythonhosted.org/packages/45/37/edbf1b0707709013c0cf2e8317e03d97ed29bf4cac709fe328904ae92a38/click-8.5.1.tar.gz"
    sha256 "9bbfada76703fd1d784b83eea012e3e8c6a001a876543ef104fa56aaaeb072b4"
  end

  resource "cyclopts" do
    url "https://files.pythonhosted.org/packages/de/37/37aea79f1beb9ad69f780b5f088d81b5bcfd3f3deb55269e67adb3e0c0cc/cyclopts-5.9.0.tar.gz"
    sha256 "b356fb0133ed7a26286135b7799d4e0328bb141ce185059cbe64d773d07190a6"
  end

  resource "docstring-parser" do
    url "https://files.pythonhosted.org/packages/e0/4d/f332313098c1de1b2d2ff91cf2674415cc7cddab2ca1b01ae29774bd5fdf/docstring_parser-0.18.0.tar.gz"
    sha256 "292510982205c12b1248696f44959db3cdd1740237a968ea1e2e7a900eeb2015"
  end

  resource "h11" do
    url "https://files.pythonhosted.org/packages/01/ee/02a2c011bdab74c6fb3c75474d40b3052059d95df7e73351460c8588d963/h11-0.16.0.tar.gz"
    sha256 "4e35b956cf45792e4caa5885e69fba00bdbc6ffafbfa020300e549b208ee5ff1"
  end

  resource "httpcore" do
    url "https://files.pythonhosted.org/packages/06/94/82699a10bca87a5556c9c59b5963f2d039dbd239f25bc2a63907a05a14cb/httpcore-1.0.9.tar.gz"
    sha256 "6e34463af53fd2ab5d807f399a9b45ea31c3dfa2276f15a2c3f00afff6e176e8"
  end

  resource "httpcore2" do
    url "https://files.pythonhosted.org/packages/ee/c4/98a56d2345696b70ce89f794e630dffbeb5629e2aa0387f6ee8974c52f0b/httpcore2-2.18.4.tar.gz"
    sha256 "f8f285fb4c43aa6225502cedc15e12f0f92f1e1db336299f0e2992df9a925458"
  end

  resource "httpx" do
    url "https://files.pythonhosted.org/packages/9a/d5/b4d2c4d397b7c0222635cd069098f232fb5cba31f6749e77b339e263b52c/httpx-0.29.0.tar.gz"
    sha256 "700928ee6c1f4213795e67c47eba8f8553639069fea89199f71d654e38edc593"
  end

  resource "httpx2" do
    url "https://files.pythonhosted.org/packages/11/98/fa05686ed01cbdae6f85d6bc92448f8c432821096a525763716713825c5a/httpx2-2.18.4.tar.gz"
    sha256 "7004a5b106745b48a99065df79d62b7718a5ae8808e50ed2dfc11b0609972e19"
  end

  resource "idna" do
    url "https://files.pythonhosted.org/packages/f4/93/83426e4c44739bb1a111a50d9bbb4a6153da9626b0a662a5abf646d95a02/idna-3.22.tar.gz"
    sha256 "136575f565152762663bf6bd8c7f11b78fc2e31c9b7bc2305c5a7bc61b7788ed"
  end

  resource "jeepney" do
    url "https://files.pythonhosted.org/packages/7b/6f/357efd7602486741aa73ffc0617fb310a29b588ed0fd69c2399acbb85b0c/jeepney-0.9.0.tar.gz"
    sha256 "cf0e9e845622b81e4a28df94c40345400256ec608d0e55bb8a3feaa9163f5732"
  end

  resource "jsonschema" do
    url "https://files.pythonhosted.org/packages/b3/fc/e067678238fa451312d4c62bf6e6cf5ec56375422aee02f9cb5f909b3047/jsonschema-4.26.0.tar.gz"
    sha256 "0c26707e2efad8aa1bfc5b7ce170f3fccc2e4918ff85989ba9ffa9facb2be326"
  end

  resource "jsonschema-specifications" do
    url "https://files.pythonhosted.org/packages/19/74/a633ee74eb36c44aa6d1095e7cc5569bebf04342ee146178e2d36600708b/jsonschema_specifications-2025.9.1.tar.gz"
    sha256 "b540987f239e745613c7a9176f3edb72b832a4ac465cf02712288397832b5e8d"
  end

  resource "lz4" do
    url "https://files.pythonhosted.org/packages/57/51/f1b86d93029f418033dddf9b9f79c8d2641e7454080478ee2aab5123173e/lz4-4.4.5.tar.gz"
    sha256 "5f0b9e53c1e82e88c10d7c180069363980136b9d7a8306c4dca4f760d60c39f0"
  end

  resource "markdown-it-py" do
    url "https://files.pythonhosted.org/packages/d6/42/7307c420a8571c10f5a10ecc9f5cccbb433093f4ba69e03f32efb09e05e6/markdown_it_py-4.4.0.tar.gz"
    sha256 "fd3818d620986c906b06e15cd8d2013a55fe58c948ce1fe6f2ebf926145a0503"
  end

  resource "mcp" do
    url "https://files.pythonhosted.org/packages/b4/15/6cf6ac2bd3132052f1339f366a5684940083a291834ce973bd6cead7c083/mcp-2.4.1.tar.gz"
    sha256 "9617ceb4193b1f6600c38749a71a5ec707fbc1201f8ae5bff2d951252eb5030d"
  end

  resource "mcp-types" do
    url "https://files.pythonhosted.org/packages/7b/c6/7826eabde68c0a74093477d0f07d81b418ceaa49812a5e19d8745c017af9/mcp_types-2.4.1.tar.gz"
    sha256 "330e190ecf6bf41386cf101fd275545f68479887c2c44d622658d749b367295a"
  end

  resource "mdurl" do
    url "https://files.pythonhosted.org/packages/d6/54/cfe61301667036ec958cb99bd3efefba235e65cdeb9c84d24a8293ba1d90/mdurl-0.1.2.tar.gz"
    sha256 "bb413d29f5eea38f31dd4754dd7377d4465116fb207585f97bf925588687c1ba"
  end

  resource "opentelemetry-api" do
    url "https://files.pythonhosted.org/packages/ce/34/4c10355ecd42186c1b6585ec1bb8515e7ea2b62aa271664feb60f723e9e1/opentelemetry_api-1.46.2.tar.gz"
    sha256 "8d740299afccbd592fce4e3b37cb48f5f4719ed1ace5415b6e5db9654725ad16"
  end

  resource "prompt-toolkit" do
    url "https://files.pythonhosted.org/packages/7d/ea/39b988c938f75cb75d7045b5c69f8bfed47ee2152c8837fb403de29d6fb8/prompt_toolkit-3.0.53.tar.gz"
    sha256 "9ec8a0ad96d5c56148b3f914aa79c1564c3fde5d2e6b876e7bc327e353cf8fa6"
  end

  resource "pycryptodomex" do
    url "https://files.pythonhosted.org/packages/f3/c2/f5855412372e47d635599a97c00cfcf9fc40accac9436a11bf9ded19f859/pycryptodomex-3.24.2.tar.gz"
    sha256 "e4dbc29e2575365d15e272f769329106277649aea081e2119cf43d66950f8f8f"
  end

  resource "pygments" do
    url "https://files.pythonhosted.org/packages/79/ed/5d12f19e8ad5e6a2ba0e1e10cdb1de6ee77a266065dc893645412aeb82bc/pygments-2.21.1.tar.gz"
    sha256 "53c6f74de0141a082ac434e208b3f467b4698804b75b40e5e1570f331b04243d"
  end

  resource "pyjwt" do
    url "https://files.pythonhosted.org/packages/43/ea/5194e52748b0da83d71e082d75496eaec6e58f419f5e184786ded517e6a9/pyjwt-2.15.1.tar.gz"
    sha256 "4f259e80cdfb6b3fc18a7de51fd1ef9ec79652f25019bae68975ca2468a34df8"
  end

  resource "python-multipart" do
    url "https://files.pythonhosted.org/packages/fa/17/7e96d50b03f937bdd5702269da3c680d4fcd483f29d7caa6a38696332743/python_multipart-0.0.37.tar.gz"
    sha256 "fb853e2f2e160cd6139a296c638bb656ab78c5fd37ae07b73e50801b7d936808"
  end

  resource "questionary" do
    url "https://files.pythonhosted.org/packages/f6/45/eafb0bba0f9988f6a2520f9ca2df2c82ddfa8d67c95d6625452e97b204a5/questionary-2.1.1.tar.gz"
    sha256 "3d7e980292bb0107abaa79c68dd3eee3c561b83a0f89ae482860b181c8bd412d"
  end

  resource "referencing" do
    url "https://files.pythonhosted.org/packages/22/f5/df4e9027acead3ecc63e50fe1e36aca1523e1719559c499951bb4b53188f/referencing-0.37.0.tar.gz"
    sha256 "44aefc3142c5b842538163acb373e24cce6632bd54bdb01b21ad5863489f50d8"
  end

  resource "rich" do
    url "https://files.pythonhosted.org/packages/c0/8f/0722ca900cc807c13a6a0c696dacf35430f72e0ec571c4275d2371fca3e9/rich-15.0.0.tar.gz"
    sha256 "edd07a4824c6b40189fb7ac9bc4c52536e9780fbbfbddf6f1e2502c31b068c36"
  end

  resource "rich-rst" do
    url "https://files.pythonhosted.org/packages/cf/0e/faf7c7e36630561e3e9611730c47510cd972dd5fde8f95941ff78f76accd/rich_rst-2.2.0.tar.gz"
    sha256 "b1e6a67f8f694a6f36035624bf73e2b1a0a4be13edaf3ba5e654d9758b61073a"
  end

  resource "sse-starlette" do
    url "https://files.pythonhosted.org/packages/36/52/46ebdd901cbd91ff03a000a10ab632d2b97a57aff59c712e981f23f24ee8/sse_starlette-5.0.1.tar.gz"
    sha256 "78e5b6f2924cc1a2879421048b418fad44e67ed3a099f27154a2ba3628976990"
  end

  resource "starlette" do
    url "https://files.pythonhosted.org/packages/91/87/250059077b15ef8892c054aa12a5cf4c7dc9e546c5d91bc07ccfb04c6e56/starlette-1.11.2.tar.gz"
    sha256 "1b1fea89bb142be4c71d5f5570ad4f113a418c5909c5bb351a69a041a4cd89dc"
  end

  resource "tomli-w" do
    url "https://files.pythonhosted.org/packages/19/75/241269d1da26b624c0d5e110e8149093c759b7a286138f4efd61a60e75fe/tomli_w-1.2.0.tar.gz"
    sha256 "2dd14fac5a47c27be9cd4c976af5a12d87fb1f0b4512f81d69cce3b35ae25021"
  end

  resource "truststore" do
    url "https://files.pythonhosted.org/packages/ee/9f/c5201d42a484c061e528825fc8e2d565f5abd50a4ced6fb7d29c4ec99b2b/truststore-0.10.5.tar.gz"
    sha256 "30d36967ccaded5cbb38d602c433f53600036c79d502f4533a49b60a03bbefcd"
  end

  resource "tzlocal" do
    url "https://files.pythonhosted.org/packages/d8/89/2bd035df331499589fc92e59375c17c6cea6a500453b2c5f6a6ec9572825/tzlocal-5.4.5.tar.gz"
    sha256 "ba976898bad27945178c9ca25c222c19e322b30c10342b9f40b46714f70d2d5f"
  end

  resource "uvicorn" do
    url "https://files.pythonhosted.org/packages/2c/8f/89bff6f7703a2663a234374ee3ae9ec6b99815cb4cfbec2b9f78f781b749/uvicorn-0.58.0.tar.gz"
    sha256 "fa388b2da85283ab6fe2d656cff2c5e067c510b10db907ef71b5903deca4c62f"
  end

  resource "wcwidth" do
    url "https://files.pythonhosted.org/packages/43/a6/114e50f93bd51e33ab779669147a48df337a1f3e7baf03a4e20000a5ce36/wcwidth-0.9.7.tar.gz"
    sha256 "162be8bf3bde0e5400e0bac6de3ae27a2b817d9fe6c64f31586b1c6a3cf7d17a"
  end

  resource "xdg-base-dirs" do
    url "https://files.pythonhosted.org/packages/0c/d7/e4723658e5a6e36de07c6b11428a83ad6d7cceaa5f28a77ac6dd46bc1565/xdg_base_dirs-6.1.0.tar.gz"
    sha256 "552729eabe55170f285954374f29bb03ba6b6dea10910f48785e69cb95215a06"
  end

  def install
    virtualenv_install_with_resources

    # `jh completion <shell>` takes the shell as a positional arg.
    # Omitting `shell_parameter_format:` (the default `nil`) passes the
    # bare shell name positionally — exactly what jh expects.
    generate_completions_from_executable(bin/"jh", "completion")
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/jh --version").strip
    assert_match "#compdef jh", shell_output("#{bin}/jh completion zsh")
    system libexec/"bin/python", "-c", "import mcp.server"
  end
end
