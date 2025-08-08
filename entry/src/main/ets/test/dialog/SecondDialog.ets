// file: src/main/ets/dialogs/SecondDialog.ets

@Component
export struct SecondDialog {
  // @Link 用来接收关闭弹窗的控制权
  @Link isVisible: boolean;
  private message: string = '我是二级弹窗！';

  build() {
    Column() {
      Text(this.message)
        .fontSize(20)
        .fontWeight(FontWeight.Bold)
        .margin({ bottom: 20 })

      Button('关闭二级弹窗')
        .onClick(() => {
          // 通过修改绑定的 isVisible 变量来关闭自己
          this.isVisible = false;
        })
    }
    .width('70%')
    .padding(20)
    .backgroundColor(Color.White)
    .borderRadius(15)
    .shadow({ radius: 6, color: '#2F000000' })
    .borderRadius(15)
    .margin({
      top: '20%',
      bottom: '20%'
    })
  }
}