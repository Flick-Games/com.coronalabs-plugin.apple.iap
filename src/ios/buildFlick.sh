#!/bin/bash -e
# Flick Games: builds plugin.apple.iap for iPhone and deploys it as the games.flick package the game builds with.
# The upstream build.sh also builds the simulator, Mac and tvOS variants, which the game does not use.
cd "$(dirname "$0")"
DEST="$HOME/Solar2DPlugins/games.flick/plugin.apple.iap/iphone"

xcodebuild -project IAPPlugin.xcodeproj -target plugin_iap -configuration Release -sdk iphoneos \
	IPHONEOS_DEPLOYMENT_TARGET=15.0 clean build

STAGE="$(mktemp -d)"
cp build/Release-iphoneos/libplugin_iap.a metadata.lua "$STAGE/"
mkdir -p "$DEST"
tar -czf "$DEST/data.tgz" -C "$STAGE" ./libplugin_iap.a ./metadata.lua
rm -rf "$STAGE"
echo "Deployed $DEST/data.tgz"
