@Entry
@Component
struct Index {
  @State message: string = 'Hello World';

  build() {
    Column() {
      Text('小说简介')
        .width('100%')
        .height(40)
        .backgroundColor(Color.Blue)
        .padding(5)
    }
    .align(Alignment.Top)
  }
}

