@Entry
@Component
struct Index {
  build() {
    Column({space:30}) {
      Text('圆角1')
        .width(100)
        .height(40)
        .backgroundColor('#f60')
        .borderRadius(5)
      Text('圆角2 胶囊状 圆角半径 = 高度 / 2')
        .width('100%')
        .height(40)
        .backgroundColor('#f60')
        .borderRadius(20)
      // 正圆 圆角半径 = 正方形尺寸 / 2
      Image($r('app.media.jay'))
        .width(100)
        .backgroundColor('#f60')
        .borderRadius(50)
      Text('圆角3 四个角半径不同')
        .width(100)
        .height(40)
        .backgroundColor('#fc0')
        .borderRadius({
          topLeft:5,
          topRight:10,
          bottomRight:20,
          bottomLeft:40
        })
    }
  }
}

