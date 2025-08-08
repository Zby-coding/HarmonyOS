@Entry
@Component
struct FlexWrap_test {
  build() {
    Column() {
      FlexWrap_wrap()
    }
  }
}

@Component
 // 当子容器尺寸超过父容器时，通过此属性可以实现组件换行
struct FlexWrap_wrap {
  build() {
    Flex({wrap:FlexWrap.Wrap}) {
      Text('1')
        .width('33%')
        .height(30)
        .backgroundColor(Color.Orange)
      Text('2')
        .width('33%')
        .height(30)
        .backgroundColor(Color.Pink)
      Text('3')
        .width('33%')
        .height(30)
        .backgroundColor(Color.Blue)
      Text('4')
        .width('33%')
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