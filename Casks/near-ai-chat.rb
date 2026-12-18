cask "near-ai-chat" do
  version "1.0.42"
  sha256 "cc8e4611c59c92d380f3d6090d107ad033af642ee11a382ce4f547e9cb38b893"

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
