{
  lib,
  fetchurl,
  stdenvNoCC,
}:
let
  inherit (stdenvNoCC.hostPlatform) system;
  supported = {
    x86_64-linux = {
      url = "https://github.com/blacktop/ida-mcp-rs/releases/download/v9.5.3/ida-mcp_9.5.3_Linux_x86_64.tar.gz";
      hash = "sha256-f5sypndi1+n16PUF/a/nSufRVoT4HZ+PXyZhDBNWfu8=";
    };
    aarch64-linux = {
      url = "https://github.com/blacktop/ida-mcp-rs/releases/download/v9.5.3/ida-mcp_9.5.3_Linux_arm64.tar.gz";
      hash = "sha256-v35RQLBFeFmkQbDjsg7hlsQPptK9mZnlsui+MNYmm28=";
    };
    x86_64-darwin = {
      url = "https://github.com/blacktop/ida-mcp-rs/releases/download/v9.5.3/ida-mcp_9.5.3_Darwin_x86_64.tar.gz";
      hash = "sha256-Il/BIsQv/dsRGhNuU0h6zihaAC73ufiozlXKjkSDEAY=";
    };
    aarch64-darwin = {
      url = "https://github.com/blacktop/ida-mcp-rs/releases/download/v9.5.3/ida-mcp_9.5.3_Darwin_arm64.tar.gz";
      hash = "sha256-tBWujTP2ajTYXUYCWTSNE1dVUYdQjW1jpIQOK4KD6mc=";
    };
  };
  platform = supported.${system} or (throw "ida-mcp: unsupported system ${system}");
in
stdenvNoCC.mkDerivation {
  pname = "ida-mcp";
  version = "9.5.3";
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
