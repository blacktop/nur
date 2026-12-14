{
  lib,
  fetchurl,
  stdenvNoCC,
}:
let
  inherit (stdenvNoCC.hostPlatform) system;
  supported = {
    x86_64-linux = {
      url = "https://github.com/blacktop/ida-mcp-rs/releases/download/v9.5.4/ida-mcp_9.5.4_Linux_x86_64.tar.gz";
      hash = "sha256-bDclPBQY4rJgjtyA+3CKywlQi8d52j/018j4YMTEQ4s=";
    };
    aarch64-linux = {
      url = "https://github.com/blacktop/ida-mcp-rs/releases/download/v9.5.4/ida-mcp_9.5.4_Linux_arm64.tar.gz";
      hash = "sha256-VwXQXp2ocJrJ7n35865CUvOcWGVXff0MteH0TQKR+Vc=";
    };
    x86_64-darwin = {
      url = "https://github.com/blacktop/ida-mcp-rs/releases/download/v9.5.4/ida-mcp_9.5.4_Darwin_x86_64.tar.gz";
      hash = "sha256-K0UlsFCbavoSI1dHhcuZk/68iB/Wj0Fv9E695G+z91E=";
    };
    aarch64-darwin = {
      url = "https://github.com/blacktop/ida-mcp-rs/releases/download/v9.5.4/ida-mcp_9.5.4_Darwin_arm64.tar.gz";
      hash = "sha256-UIRaxbdZ/LU1lqiF4VLK0fMEkVbfaKxP0pDC08Liyug=";
    };
  };
  platform = supported.${system} or (throw "ida-mcp: unsupported system ${system}");
in
stdenvNoCC.mkDerivation {
  pname = "ida-mcp";
  version = "9.5.4";
  src = fetchurl {
    url = platform.url;
    sha256 = platform.hash;
  };
  sourceRoot = ".";
  installPhase = ''
    mkdir -p $out/bin
    cp -v ./ida-mcp $out/bin/ida-mcp
    if [ -f ./ida-mcp-bin ]; then
      cp -v ./ida-mcp-bin $out/bin/ida-mcp-bin
    fi
  '';
  meta = {
    description = "Headless IDA Pro MCP Server for AI-powered binary analysis";
    homepage = "https://github.com/blacktop/ida-mcp-rs";
    license = lib.licenses.mit;
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
    platforms = lib.attrNames supported;
  };
}
