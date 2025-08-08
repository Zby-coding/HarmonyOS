@Entry
@Component
struct StateStylesTest {
  @State message: string = '测试多态样式';

  build() {
    Column() {
      Button('点我')
      TextInput()
        .border({ width: 2, color: Color.Black })
        .margin(20)
      Button(this.message + '按钮 点我 ok?')
        .width(150)
        .fontSize(20)
        .type(ButtonType.Circle)
        //设置多态样式 相当于css的伪类
        .stateStyles({
          // 通过tab来获取焦点
          focused: {
            .backgroundColor(Color.Pink)
          },
          // 点击或触摸时触发
          pressed: {
            .backgroundColor(Color.Orange)
          },
          normal: {
            .backgroundColor(Color.Blue)
          }

        })
    }
    .height('100%')
    .width('100%')
    .justifyContent(FlexAlign.Center)
    .alignItems(HorizontalAlign.Center)
  }
}