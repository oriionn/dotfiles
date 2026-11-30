#!/usr/bin/env bash

# Script de mise à jour des SHA et flatpaks pour Silverbullet et Hytale

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
FLATPAKS_DIR="$SCRIPT_DIR/flatpaks"

echo "🔄 Mise à jour des flatpaks et leurs SHA..."

# Mise à jour de Silverbullet
echo ""
echo "📦 Mise à jour de Silverbullet..."
SILVERBULLET_URL="https://release.silverbullet.md/flatpak/silverbullet.flatpakref"
SILVERBULLET_SHA_FILE="$FLATPAKS_DIR/silverbullet.sha256.txt"

echo "   Téléchargement de la flatpakref..."
TEMP_REF=$(mktemp)
curl -sL "$SILVERBULLET_URL" -o "$TEMP_REF"

echo "   Calcul du SHA256..."
NEW_SHA=$(nix-hash --type sha256 --flat --base32 "$TEMP_REF")
OLD_SHA=$(cat "$SILVERBULLET_SHA_FILE")

if [ "$NEW_SHA" != "$OLD_SHA" ]; then
    echo "   ✅ Nouveau SHA trouvé !"
    echo "      Ancien: $OLD_SHA"
    echo "      Nouveau: $NEW_SHA"
    echo "$NEW_SHA" > "$SILVERBULLET_SHA_FILE"
else
    echo "   ℹ️  Pas de mise à jour (SHA identique)"
fi

rm "$TEMP_REF"

# Mise à jour de Hytale
echo ""
echo "🎮 Mise à jour de Hytale..."
HYTALE_URL="https://launcher.hytale.com/builds/release/linux/amd64/hytale-launcher-latest.flatpak"
HYTALE_FLATPAK="$FLATPAKS_DIR/hytale/app.flatpak"
HYTALE_SHA_FILE="$FLATPAKS_DIR/hytale/sha256.txt"

echo "   Téléchargement du flatpak..."
TEMP_FLATPAK=$(mktemp)
curl -sL "$HYTALE_URL" -o "$TEMP_FLATPAK"

echo "   Calcul du SHA256..."
NEW_SHA=$(nix-hash --type sha256 --flat --base32 "$TEMP_FLATPAK")
OLD_SHA=$(cat "$HYTALE_SHA_FILE")

if [ "$NEW_SHA" != "$OLD_SHA" ]; then
    echo "   ✅ Nouveau SHA trouvé !"
    echo "      Ancien: $OLD_SHA"
    echo "      Nouveau: $NEW_SHA"
    mv "$TEMP_FLATPAK" "$HYTALE_FLATPAK"
    echo "$NEW_SHA" > "$HYTALE_SHA_FILE"
else
    echo "   ℹ️  Pas de mise à jour (SHA identique)"
    rm "$TEMP_FLATPAK"
fi

echo ""
echo "✅ Mise à jour terminée !"
