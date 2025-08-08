// file: src/main/ets/pages/Index.ets
import {FirstDialog} from './FirstDialog ';

@Entry
@Component
struct Index {
  // 控制一级弹窗的状态
  @State isFirstDialogVisible: boolean = false;
  // 创建一级弹窗的控制器
  dialogController: CustomDialogController = new CustomDialogController({
    builder: this.FirstDialogBuilder(),
    autoCancel: true,
    onWillDismiss: () => {
      this.isFirstDialogVisible = false;
    }
  });

  // 使用 @Builder 定义一级弹窗的UI
  @Builder
  FirstDialogBuilder() {
    FirstDialog({
      // 将控制一级弹窗可见性的状态变量，通过 $ 传递
      isVisible: $isFirstDialogVisible
    })
  }

  build() {
    Column() {
      Text('点击按钮，开始嵌套弹窗之旅')
        .fontSize(20)
        .margin(20)

      Button('打开一级弹窗')
        .onClick(() => {
          this.isFirstDialogVisible = true;
          this.dialogController.open();
        })
    }
    .width('100%')
    .height('100%')
    .justifyContent(FlexAlign.Center)
  }
}