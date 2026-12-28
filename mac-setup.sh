#!/bin/bash
# Gets the Stellar glasses iPhone app ready in Xcode on a Mac.
# It downloads this project and one build tool, makes the Xcode project, and opens it.
# It does not ask for any password and changes nothing outside "Stellar Glasses" in your home folder.
set -euo pipefail

REPO="https://raw.githubusercontent.com/connord1863-crypto/stellar-glasses/main"
DIR="$HOME/Stellar Glasses"
say() { printf '\n\033[1m%s\033[0m\n' "$1"; }
stop() { printf '\n\033[31mSTOP: %s\033[0m\n' "$1"; exit 1; }
# newer_or_same HAVE NEED
newer_or_same() {
  local h1 h2 n1 n2
  h1="$(echo "$1" | cut -d. -f1)"; h2="$(echo "$1.0" | cut -d. -f2)"
  n1="$(echo "$2" | cut -d. -f1)"; n2="$(echo "$2.0" | cut -d. -f2)"
  [ "$h1" -gt "$n1" ] || { [ "$h1" -eq "$n1" ] && [ "$h2" -ge "$n2" ]; }
}

say "1/4  Checking this Mac"
[ "$(uname)" = "Darwin" ] || stop "This only works on a Mac."
OS="$(sw_vers -productVersion)"
newer_or_same "$OS" 26.2 || stop "This Mac has macOS $OS. It needs 26.2 or newer: System Settings > General > Software Update."
echo "macOS $OS is fine."
[ -d /Applications/Xcode.app ] || stop "Xcode is not installed yet. Get it from the App Store, open it once, then run this again."
export DEVELOPER_DIR=/Applications/Xcode.app/Contents/Developer
XC="$(xcodebuild -version 2>/dev/null | awk 'NR==1 {print $2}' || true)"
[ -n "$XC" ] || stop "Open Xcode once, agree to its terms and let it finish installing. Then run this again."
newer_or_same "$XC" 26.4 || stop "Xcode $XC is too old. Update it to 26.4 or newer in the App Store."
echo "Xcode $XC is fine."

say "2/4  Downloading the app code"
mkdir -p "$DIR"; cd "$DIR"
curl -fsSL -o stellar-glasses.zip "$REPO/stellar-glasses.zip"
unzip -qo stellar-glasses.zip
echo "Saved in: $DIR"

say "3/4  Making the Xcode project"
curl -fsSL -o xcodegen.zip https://github.com/yonaskolb/XcodeGen/releases/download/2.49.1/xcodegen.zip
echo "85a9fc411a8d0c1679093b9cd56f6cc4d6b360758eb8a0819cc730e10730f63b  xcodegen.zip" | shasum -a 256 -c - \
  || stop "The build tool did not match its fingerprint, so it was not used."
unzip -qo xcodegen.zip
cd ClaudeVision/ios
NAME="$(whoami | tr '[:upper:]' '[:lower:]' | tr -cd 'a-z0-9')"
[ -f Config/Local.xcconfig ] || echo "PRODUCT_BUNDLE_IDENTIFIER = com.${NAME:-me}.stellarglasses" > Config/Local.xcconfig
"$DIR/xcodegen/bin/xcodegen" generate --quiet

say "4/4  Opening Xcode"
open -a /Applications/Xcode.app ClaudeVision.xcodeproj
echo "Done. Go back to the chat for the next steps in Xcode."
