@Entry
@Component
struct Index {
  @State message: string = 'Hello World';

  build() {
    Column({ space: 5 }) {
      Text('顶对齐')
        .align(Alignment.TopStart)
        .width('100%')
        .backgroundColor(Color.Orange)
      Text('底对齐')
        .width('100%')
        .backgroundColor(Color.Pink)
        .align(Alignment.Bottom)
      Text('居中对齐')
        .width('100%')
        .backgroundColor(Color.Blue)
        .align(Alignment.Center)
    }
  }
}
