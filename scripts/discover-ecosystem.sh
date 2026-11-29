#!/usr/bin/env bash
# Read-only machine, CLI, and subscription-lane discovery for ai-builder-starter.
# Never prints secrets, tokens, or environment variable values.

set -u

echo "=== Step 0: Machine & Ecosystem Discovery (Read-Only) ==="
echo ""

# 1. OS, CPU, RAM, GPU
os_name="$(uname -s 2>/dev/null || echo unknown)"
arch_name="$(uname -m 2>/dev/null || echo unknown)"
kernel_rel="$(uname -r 2>/dev/null || echo unknown)"

echo "[Machine]"
if [ "$os_name" = "Darwin" ]; then
  mac_ver="$(sw_vers -productVersion 2>/dev/null || echo unknown)"
  cpu_cores="$(sysctl -n hw.ncpu 2>/dev/null || echo unknown)"
  mem_bytes="$(sysctl -n hw.memsize 2>/dev/null || echo 0)"
  ram_gb="$(awk -v b="$mem_bytes" 'BEGIN { if (b > 0) printf "%.0f GB", b / 1073741824; else print "unknown" }')"
  gpu_info="$(system_profiler SPDisplaysDataType 2>/dev/null | awk -F': ' '/Chipset Model:/ {printf "%s%s", (c++?", ":""), $2} END {if (!c) print "unknown"}')"
  echo "  OS: macOS $mac_ver ($os_name $arch_name, kernel $kernel_rel)"
  echo "  CPU cores: $cpu_cores"
  echo "  RAM: $ram_gb"
  echo "  GPU: $gpu_info"
elif [ "$os_name" = "Linux" ]; then
  distro="Linux"
  if [ -r /etc/os-release ]; then
    distro="$(awk -F= '/^PRETTY_NAME=/{gsub(/"/, "", $2); print $2; exit}' /etc/os-release)"
  fi
  cpu_cores="$(nproc 2>/dev/null || echo unknown)"
  mem_kb="$(awk '/^MemTotal:/ {print $2; exit}' /proc/meminfo 2>/dev/null || echo 0)"
  ram_gb="$(awk -v k="$mem_kb" 'BEGIN { if (k > 0) printf "%.1f GB", k / 1048576; else print "unknown" }')"
  if command -v nvidia-smi >/dev/null 2>&1; then
    gpu_info="$(nvidia-smi --query-gpu=name,memory.total --format=csv,noheader 2>/dev/null | paste -sd '; ' -)"
    [ -z "$gpu_info" ] && gpu_info="nvidia-smi present (query unavailable)"
  elif command -v lspci >/dev/null 2>&1; then
    gpu_info="$(lspci 2>/dev/null | awk -F': ' '/VGA|3D|Display/ {printf "%s%s", (c++?"; ":""), $2} END {if (!c) print "none detected"}')"
  else
    gpu_info="unknown"
  fi
  echo "  OS: $distro ($os_name $arch_name, kernel $kernel_rel)"
  echo "  CPU cores: $cpu_cores"
  echo "  RAM: $ram_gb"
  echo "  GPU: $gpu_info"
else
  echo "  OS: $os_name $arch_name ($kernel_rel)"
  echo "  CPU/RAM/GPU: inspect manually on this platform"
fi

echo ""
echo "[Agent CLIs]"
installed_agents=0
for cli in agy claude codex cursor-agent grok kiro-cli ollama; do
  if path="$(command -v "$cli" 2>/dev/null)"; then
    installed_agents=$((installed_agents + 1))
    echo "  [installed] $cli -> $path"
  else
    echo "  [missing]   $cli"
  fi
done

echo ""
echo "[Builder Tooling & Editors]"
for tool in cursor code gh git node npm python3; do
  if path="$(command -v "$tool" 2>/dev/null)"; then
    ver=""
    case "$tool" in
      node) ver=" ($(node -v 2>/dev/null || true))" ;;
      npm) ver=" ($(npm -v 2>/dev/null || true))" ;;
      python3) ver=" ($(python3 --version 2>/dev/null | awk '{print $2}' || true))" ;;
    esac
    echo "  [installed] $tool$ver -> $path"
  else
    echo "  [missing]   $tool"
  fi
done

if [ "$os_name" = "Darwin" ]; then
  echo ""
  echo "[Desktop IDEs (/Applications)]"
  for app in Antigravity.app Cursor.app Claude.app "Visual Studio Code.app" Ollama.app; do
    if [ -d "/Applications/$app" ] || [ -d "$HOME/Applications/$app" ]; then
      echo "  [installed] $app"
    else
      echo "  [missing]   $app"
    fi
  done
fi

echo ""
echo "[Subscription Lanes & Local State Presence (No Secrets Printed)]"
check_dir_presence() {
  label="$1"
  dir_path="$2"
  if [ -d "$dir_path" ]; then
    echo "  [present]   $label ($dir_path)"
  else
    echo "  [none]      $label"
  fi
}

check_dir_presence "Antigravity config" "$HOME/.gemini/antigravity"
check_dir_presence "Claude config" "$HOME/.claude"
check_dir_presence "Codex config" "$HOME/.codex"
check_dir_presence "Cursor config" "$HOME/.cursor"
check_dir_presence "Grok config" "$HOME/.grok"
check_dir_presence "Kiro config" "$HOME/.kiro"
check_dir_presence "Ollama models" "$HOME/.ollama"

if command -v gh >/dev/null 2>&1; then
  if gh auth status >/dev/null 2>&1; then
    echo "  [ready]     GitHub CLI (gh authenticated)"
  else
    echo "  [unauthed]  GitHub CLI (run: gh auth login)"
  fi
fi

if command -v ollama >/dev/null 2>&1; then
  model_count="$(ollama list 2>/dev/null | awk 'NR>1 && NF>0 {c++} END {print c+0}')"
  echo "  [local-llm] Ollama installed ($model_count local model(s) listed)"
fi

echo ""
echo "[API Key Env Var Presence (Values Never Printed)]"
for var_name in ANTHROPIC_API_KEY OPENAI_API_KEY GEMINI_API_KEY XAI_API_KEY GROK_API_KEY VERCEL_TOKEN; do
  if [ -n "${!var_name:-}" ]; then
    echo "  [set]       $var_name"
  else
    echo "  [unset]     $var_name"
  fi
done

echo ""
echo "[Summary]"
echo "  Agent CLIs detected: $installed_agents / 7 (agy, claude, codex, cursor-agent, grok, kiro-cli, ollama)"
echo "  Next: Pick your primary builder lane, keep credentials isolated per workspace,"
echo "  and choose Minimal or Lean Core skills in CAPABILITY-INDEX.md before coding."
