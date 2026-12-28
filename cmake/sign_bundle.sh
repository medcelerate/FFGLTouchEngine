#!/bin/bash
# Signs the embedded TouchEngine framework, then signs the bundle itself.
# Usage: sign_bundle.sh <bundle_path>
set -e

BUNDLE="$1"

if [ -z "$BUNDLE" ]; then
    echo "Usage: $0 <bundle_path>"
    exit 1
fi

NESTED="$BUNDLE/Contents/Frameworks/TouchEngine.framework/Versions/Current/Frameworks"
codesign --force --sign - --timestamp=none "$NESTED"/*.dylib "$NESTED/IPM.framework"
codesign --force --sign - --timestamp=none "$BUNDLE/Contents/Frameworks/TouchEngine.framework"
codesign --force --sign - --timestamp=none "$BUNDLE"
codesign --verify --deep --strict "$BUNDLE"
