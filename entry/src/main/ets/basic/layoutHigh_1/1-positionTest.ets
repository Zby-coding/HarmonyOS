@Entry
@Component
struct positionTest {
  build() {
    Column() {
      Text('张淇乐')
        .width('80')
        .height(40)
        .backgroundColor(Color.Pink)
        // 参照父组件左上角进行偏移，
        // 定位后的组件不再占用自身原有位置
        .position({
          x: 0,
          y: 0
        })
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