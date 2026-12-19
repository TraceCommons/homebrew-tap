cask "near-ai-chat" do
  version "1.0.43"
  sha256 "076dfbad5b019d7ac2b2d1ea5884acb5b5fbe419d23109e86f8faff7b45c90d0"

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
