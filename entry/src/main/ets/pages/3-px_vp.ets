
@Entry
@Component
struct Index {
  @State message: string = 'Hello World';

  build() {
    Column() {
      Text('vp单位')
        .width(100)
        .height(100)
        .backgroundColor(Color.Black)
      Text('px单位')
        .width('100px')
        .height('100px')
        .backgroundColor(Color.Pink)
    }
  }
}
