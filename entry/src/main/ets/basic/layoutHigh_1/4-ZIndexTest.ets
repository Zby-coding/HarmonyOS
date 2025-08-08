@Entry
@Component
struct ZIndexTest {
  build() {
    Column() {
      Text('内容1')
        .width(100)
        .height(50)
        .backgroundColor(Color.Orange)
        .position({x:0,y:0})
        .zIndex(1)
      Text('内容2')
        .width(200)
        .height(60)
        .backgroundColor(Color.Pink)
        .position({x:50,y:30})
       // .zIndex(3)
    }
    .layoutStyles()
  }
}

@Styles
function layoutStyles() {
  .width('100%')
  .height(200)
  .backgroundColor('#ccc')
}