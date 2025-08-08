@Entry
@Component
struct FlexCrossAxisAlign {
  build() {
    Column() {
      AlignmentStretch()
      AlignmentBaseline()
    }
  }
}

@Component
  //交叉轴方向拉伸填充
  // 若未设置尺寸，则拉伸容器尺寸
struct AlignmentStretch {
  build() {
    Flex({ alignItems: ItemAlign.Stretch, justifyContent: FlexAlign.SpaceBetween }) {
      Text('1')
        .width(30)
        .height(30)
        .backgroundColor(Color.Orange)
      Text('2')
        .width(30)
        .height(30)
        .backgroundColor(Color.Pink)
      Text('3')
        .width(30)
        .height(30)
        .backgroundColor(Color.Blue)
      Text('4')
        .width(30)
        .height(30)
        .backgroundColor(Color.Black)
        .fontColor(Color.White)
    }
    .layoutStyles()
  }
}

@Component
  // 交叉轴方向组件基线对齐
struct AlignmentBaseline {
  build() {
    Flex({ alignItems:ItemAlign.Baseline,justifyContent: FlexAlign.SpaceEvenly }) {
      Text('1')
        .width(30)
        .height(30)
        .backgroundColor(Color.Orange)
      Text('2')
        .width(30)
        .height(30)
        .backgroundColor(Color.Pink)
      Text('3')
        .width(30)
        .height(30)
        .backgroundColor(Color.Blue)
      Text('4')
        .width(30)
        .height(30)
        .backgroundColor(Color.Black)
        .fontColor(Color.White)
    }
    .layoutStyles()
  }
}



@Styles
function layoutStyles() {
  .width('100%')
  .height(100)
  .backgroundColor('#ccc')
}