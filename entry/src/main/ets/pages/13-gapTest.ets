@Entry
@Component
struct Index {
  build() {
    Column() {
      Image($r('app.media.jay'))
        .width(70)
      Text('大王叫我来巡山')
        .margin({top:10})
        .fontSize(14)
        .fontWeight(30)
        Button('QQ登录')
          .margin({bottom:5,top:20})
          .backgroundColor(Color.Blue)
          .fontColor(Color.White)
          .padding(5)
          .width('100%')
      Button('微信登录')
        .backgroundColor(Color.Gray)
        .fontColor(Color.Black)
        .padding(5)
        .width('100%')
    }
    .width('100%')
    .padding({left:15,right:15})
  }
}

