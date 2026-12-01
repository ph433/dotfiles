export class TestActorParent extends JSWindowActorParent {
  receiveMessage(message) {
    if (message.name === "TestActor:SwitchTab") {
      // Lấy cửa sổ trình duyệt chứa tab hiện tại
      const win = this.browsingContext.topChromeWindow;
      const gBrowser = win?.gBrowser;

      if (!gBrowser) {
        return;
      }

      // 1 là tiến tới tab bên phải, -1 là lùi về tab bên trái
      const step = message.data.direction === "ArrowRight" ? 1 : -1;

      // Chuyển tab tương đối (tham số thứ 2 là true để cho phép xoay vòng từ tab cuối về tab đầu)
      gBrowser.tabContainer.advanceSelectedTab(step, true);
    }
  }
}
