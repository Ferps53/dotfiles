#!/usr/bin/env bash
# Atualiza pkgs/kotlin-lsp.nix para o último release do Kotlin LSP no GitHub.
# Usa o .sha256 oficial da JetBrains, então não precisa baixar o tarball nem ter Nix.
# Depende só de curl, jq, xxd e base64.
set -euo pipefail

nix_file="$(dirname "$(readlink -f "$0")")/kotlin-lsp.nix"

tag=$(curl -fsSL https://api.github.com/repos/Kotlin/kotlin-lsp/releases/latest | jq -r .tag_name)
latest=${tag#kotlin-lsp/v}
current=$(sed -n 's/^ *version = "\(.*\)";/\1/p' "$nix_file")

if [[ -z "$latest" || "$latest" == "null" ]]; then
  echo "Não foi possível descobrir a última versão (tag: $tag)" >&2
  exit 1
fi

if [[ "$latest" == "$current" ]]; then
  echo "kotlin-lsp já está na última versão ($current)"
  exit 0
fi

url="https://download.jetbrains.com/language-server/kotlin-server/$latest/kotlin-server-$latest.tar.gz"
hex=$(curl -fsSL "$url.sha256" | cut -d' ' -f1)

if [[ ! "$hex" =~ ^[0-9a-f]{64}$ ]]; then
  echo "Checksum inválido para $latest: $hex" >&2
  exit 1
fi

hash="sha256-$(xxd -r -p <<<"$hex" | base64 -w0)"

sed -i \
  -e "s|^\( *version = \)\"[^\"]*\";|\1\"$latest\";|" \
  -e "s|^\( *hash = \)\"[^\"]*\";|\1\"$hash\";|" \
  "$nix_file"

echo "kotlin-lsp: $current -> $latest"
