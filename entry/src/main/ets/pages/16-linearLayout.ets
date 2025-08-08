@Entry
@Component
struct Index {
  build() {
    Column({ space: 30 }) {
      Text('圆角1')
        .width(100)
        .height(40)
        .backgroundColor('#f60')
        .borderRadius(5)
      Text('圆角1')
        .width(100)
        .height(40)
        .backgroundColor('#f60')
        .borderRadius(5)
      Text('圆角1')
        .width(100)
        .height(40)
        .backgroundColor('#f60')
        .borderRadius(5)
    }
    .width('100%')
    .height(400)
    // 内容居中展示 头和尾 距离 父容器顶部和底部间隔相等
    .justifyContent(FlexAlign.Center)
    // FlexAlign.SpaceAround 元素间距离的一半
    .justifyContent(FlexAlign.SpaceAround)
    // 间距等分
    .justifyContent(FlexAlign.SpaceEvenly)
    // 头对齐顶部 尾对齐底部
    .justifyContent(FlexAlign.SpaceBetween)
    .backgroundColor(Color.Pink)
  }
}

