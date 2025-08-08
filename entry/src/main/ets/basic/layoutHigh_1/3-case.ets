@Entry
@Component
struct _case {
  build() {
    Column({ space: 15 }) {
      Image($r('app.media.dog_fly'))
        .width(340)
        .borderRadius(10)
        .align(Alignment.Center)
      Image($r('app.media.earphone'))
        .position({x:10,y:493})
        .width(30)
        .backgroundColor(Color.Blue)
        .borderRadius(15)
      Text('飞狗MOCO')
        .fontSize(25)
        .fontWeight(FontWeight.Bold)
        .offset({x:-70,y:20})

    }
    .width('100%')
  }
}