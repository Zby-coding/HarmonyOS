@Entry
@Component
struct AlignContentTest {
  build() {
    Column() {
      Stack({alignContent:Alignment.BottomEnd}){
        Column(){}
        .width('90%')
        .height(130)
        .backgroundColor(Color.Gray)
        Text('text')
          .width('60%')
          .height('60%')
          .backgroundColor(Color.Orange)
        Button('button')
          .width('30%')
          .height('30%')
          .backgroundColor(Color.Pink)
          .fontColor('#000')
      }
      .layoutStyles()
    }
    .margin(10)
  }
}

@Styles
function layoutStyles() {
  .width('100%')
  .height(150)
  .backgroundColor('#ccc')
}