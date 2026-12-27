#!/usr/bin/env bash
set -euo pipefail

# Creates android/key.properties from environment variables or interactive input.
# Password prompts are hidden. The generated file and keystore must stay private.

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
ANDROID_DIR="$PROJECT_ROOT/android"
OUT_FILE="${1:-$ANDROID_DIR/key.properties}"

echo "Creating $OUT_FILE..."

read_env_or_prompt() {
  local var_name="$1"
  local prompt_msg="$2"
  local default_val="${3:-}"
  local secret="${4:-false}"
  local val=""

  if [ -n "${!var_name:-}" ]; then
    val="${!var_name}"
  else
    if [ -t 0 ]; then
      if [ "$secret" = "true" ]; then
        read -rsp "$prompt_msg" val
        printf '\n' >&2
      else
        read -rp "$prompt_msg" val
      fi
    else
      echo "Environment variable $var_name is not set and no TTY to prompt. Aborting." >&2
      exit 1
    fi
  fi

  if [ -z "$val" ]; then
    if [ -n "$default_val" ]; then
      val="$default_val"
    else
      echo "Value for $var_name is empty. Aborting." >&2
      exit 1
    fi
  fi

  printf '%s\n' "$val"
}

STORE_FILE=$(read_env_or_prompt "KEYSTORE_FILE" "Keystore path relative to android/ (e.g. app/upload-keystore.jks): " "app/upload-keystore.jks")
STORE_PASSWORD=$(read_env_or_prompt "KEYSTORE_PASSWORD" "Keystore (store) password: " "" "true")
KEY_ALIAS=$(read_env_or_prompt "KEY_ALIAS" "Key alias (e.g. upload): " "upload")
KEY_PASSWORD=$(read_env_or_prompt "KEY_PASSWORD" "Key password (press Enter to use store password): " "$STORE_PASSWORD" "true")

if [[ "$STORE_FILE" = /* ]]; then
  STORE_PATH="$STORE_FILE"
else
  STORE_PATH="$ANDROID_DIR/$STORE_FILE"
fi

if [ ! -f "$STORE_PATH" ]; then
  echo "Error: keystore file '$STORE_PATH' does not exist." >&2
  echo "Create it with:" >&2
  echo "  keytool -genkeypair -v -keystore \"$STORE_PATH\" -alias \"$KEY_ALIAS\" -keyalg RSA -keysize 2048 -validity 10000" >&2
  exit 1
fi

umask 077
cat > "$OUT_FILE" <<EOF
storeFile=$STORE_FILE
storePassword=$STORE_PASSWORD
keyAlias=$KEY_ALIAS
keyPassword=$KEY_PASSWORD
EOF
chmod 600 "$OUT_FILE"

echo "Wrote $OUT_FILE"
echo "Keystore: $STORE_PATH"
echo "Alias: $KEY_ALIAS"
echo "Remember: do NOT commit key.properties or your keystore to source control."