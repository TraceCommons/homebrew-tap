cask "near-ai-chat" do
  version "1.0.46"
  sha256 "137d0a7a1a94eb614841444a4ad32b32dcf6743eb406163508655d5b9b071d00"

  url "https://github.com/TraceCommons/trace-commons/releases/download/app-v#{version}/NEAR-AI-Chat-#{version}.dmg"
  name "NEAR AI Chat"
  desc "Private chat with NEAR AI models"
  homepage "https://tracecommons.ai/"

  # Chat stands alone: it does not need the Gateway. When both are
  # installed they share one core. Released and bumped together with
  # trace-commons.rb.
  depends_on macos: :sonoma

  app "NEAR AI Chat.app"

  # Quit first, as for the Gateway: a running Chat may be hosting the core
  # the Gateway is attached to.
  uninstall quit: "ai.tracecommons.shell.chat"

  zap trash: [
    "~/Library/Caches/ai.tracecommons.shell.chat",
    "~/Library/HTTPStorages/ai.tracecommons.shell.chat",
    "~/Library/Preferences/ai.tracecommons.shell.chat.plist",
  ]

  # The contributor's state under ~/Library/Application Support/trace-commons
  # is the Gateway's and is deliberately not zapped here either; see
  # trace-commons.rb.
end
