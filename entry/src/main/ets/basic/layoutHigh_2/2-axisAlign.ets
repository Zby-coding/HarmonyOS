@Entry
@Component
struct AxisAlign {
  build() {
    Column() {
      justifyContentSpaceBetween()
      justifyContentSpaceEvenly()
      justifyContentSpaceAround()
    }
  }
}

@Component
  //两端对齐 子元素之间兼具相等
struct justifyContentSpaceBetween {
  build() {
    Flex({ justifyContent: FlexAlign.SpaceBetween }) {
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
  }
}

@Component
  // 第一个元素与行首，最后一个元素与行尾，每个元素间的距离都相等
struct justifyContentSpaceEvenly {
  build() {
    Flex({ justifyContent: FlexAlign.SpaceEvenly }) {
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
  }
}

@Component
  // 第一个元素与行首，最后一个元素与行尾的距离是相邻元素间距离的一半
  //子元素两侧间距离相等
struct justifyContentSpaceAround {
  build() {
    Flex({ justifyContent: FlexAlign.SpaceAround }) {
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
  }
}

@Styles
function layoutStyles() {
  .width('100%')
  .height(200)
  .backgroundColor('#ccc')
}