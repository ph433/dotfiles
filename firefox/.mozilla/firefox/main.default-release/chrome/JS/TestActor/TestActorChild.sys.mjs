export class TestActorChild extends JSWindowActorChild {
  handleEvent(event) {
    if (event.type !== "keydown") {
      return;
    }

    // Chỉ bắt phím Ctrl + Mũi tên Trái hoặc Phải (không kèm Alt/Shift/Meta)
    if (
      event.ctrlKey &&
      !event.altKey &&
      !event.shiftKey &&
      !event.metaKey &&
      (event.key === "ArrowLeft" || event.key === "ArrowRight")
    ) {
      // Nếu trả về true (không focus hoặc ô gõ đang trống)
      if (this.isInputEmptyOrNotFocused()) {
        // Chặn hành vi mặc định của trang web để tránh xung đột
        event.preventDefault();
        event.stopPropagation();

        // Gửi lệnh lên TestActorParent kèm theo hướng mũi tên
        this.sendAsyncMessage("TestActor:SwitchTab", {
          direction: event.key, // "ArrowLeft" hoặc "ArrowRight"
        });
      }
      // Nếu false (đang gõ chữ): không làm gì cả, để trình duyệt tự xử lý (nhảy con trỏ theo từ)
    }
  }

  isInputEmptyOrNotFocused() {
    const activeEl = this.document.activeElement;
    if (!activeEl) return true;

    const tagName = activeEl.tagName.toLowerCase();
    const isEditable = activeEl.isContentEditable;

    if (tagName === "input" || tagName === "textarea") {
      return activeEl.value.trim() === "";
    }

    if (isEditable) {
      return activeEl.innerText.trim() === "";
    }

    return true;
  }
}
