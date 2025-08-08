@Entry
@Component
struct FlexCase {
  build() {
    Column({space:10}) {
      textPart()
      cardPart()
    }
    .width('100%')
    .height('100%')
    .alignItems(HorizontalAlign.Start)
  }
}

@Extend(Text)
function textStyle() {
  .fontColor(Color.Black)
  .fontSize(25)
  .margin(12)
  .backgroundColor('#F5f8f7')
  .padding(5)
}

@Component
struct textPart {
  build() {
    Text('阶段选择')
      .fontSize(40)
      .fontWeight(FontWeight.Bold)
      .fontColor(Color.Black)
      .margin(20)
  }
}

@Component
  // 交叉轴方向组件基线对齐
struct cardPart {
  build() {
    Flex({ wrap: FlexWrap.Wrap, justifyContent: FlexAlign.Start}) {
      Text('ArkUI')
        .textStyle()
      Text('ArkTS')
        .textStyle()
      Text('元服务')
        .textStyle()
      Text('界面开发')
        .textStyle()
      Text('权限控制')
        .textStyle()
    }
  }
}
