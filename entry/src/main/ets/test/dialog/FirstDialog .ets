// file: src/main/ets/dialogs/FirstDialog.ets
import { SecondDialog } from './SecondDialog';

@Component
export struct FirstDialog {
  // @Link 用来接收关闭一级弹窗的控制权
  @Link isVisible: boolean;
  // 关键点1: 为二级弹窗准备一个状态变量来控制其显示/隐藏
  @State isSecondDialogVisible: boolean = false;
  // 关键点2: 在 FirstDialog 内部创建 SecondDialog 的控制器
  // 注意：这里使用 @Builder 方法来构造弹窗内容
  dialogController: CustomDialogController = new CustomDialogController({
    builder: this.SecondDialogBuilder(), // 使用 @Builder
    autoCancel: true,
    alignment: DialogAlignment.Center, // 增加对齐方式
    customStyle: true, // 开启自定义样式

    // 当弹窗关闭时，同步状态
    onWillDismiss: () => {
      this.isSecondDialogVisible = false;
    }
  });

  // 关键点3: 使用 @Builder 定义二级弹窗的UI
  // 这样做可以轻松地将状态变量通过 $ 符号传递进去
  @Builder
  SecondDialogBuilder() {
    SecondDialog({
      // 将控制二级弹窗可见性的状态变量，通过 $ 传递给它
      isVisible: $isSecondDialogVisible
    })
  }

  build() {
    Column() {
      Text('我是一级弹窗')
        .fontSize(24)
        .fontWeight(FontWeight.Bold)
        .margin({ bottom: 20 })

      // 关键点4: 提供一个按钮来打开二级弹窗
      Button('打开二级弹窗')
        .margin({ bottom: 20 })
        .onClick(() => {
          // 修改状态，准备打开
          this.isSecondDialogVisible = true;
          // 调用控制器打开弹窗
          this.dialogController.open();
        })

      Button('关闭一级弹窗')
        .type(ButtonType.Normal)
        .backgroundColor(Color.Red)
        .onClick(() => {
          // 关闭自己
          this.isVisible = false;
        })
    }
    .width('85%')
    .padding(25)
    .backgroundColor('#F1F3F5')
    .borderRadius(20)
    .shadow({ radius: 10, color: '#1F000000' })
  }
}