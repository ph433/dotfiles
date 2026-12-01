// ==UserScript==
// @name my_web_actor
// ==/UserScript==

try {
  ChromeUtils.registerWindowActor("TestActor", {
    parent: {
      esModuleURI: "chrome://userscripts/content/TestActor/TestActorParent.sys.mjs",
    },
    child: {
      esModuleURI: "chrome://userscripts/content/TestActor/TestActorChild.sys.mjs",
      events: {
        // Bắt buộc phải đăng ký keydown ở đây thì Child mới nghe được phím bấm
        // capture: true giúp bắt sự kiện trước khi trang web (như YouTube, Facebook) chặn mất
        keydown: { capture: true },
      },
    },
    matches: ["https://*/*", "http://*/*"],
    remoteTypes: ["webIsolated", "web"],
    safeForUntrustedWebProcess: true,
    allFrames: true,
  });
} catch (e) {
  // Bỏ qua lỗi khi mở cửa sổ Firefox mới
}
