@Entry
@Component
struct offsetTest {
  build() {
    Column() {
      Text('1')
        .width('33%')
        .height(30)
        .backgroundColor(Color.Orange)
      Text('2')
        .width('33%')
        .height(30)
        .backgroundColor(Color.Pink)
        // 相对于自身左上角进行偏移
        // 相对于定位后的组件仍占有原来相同的位置
        .offset({ x: 100, y: -30 })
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