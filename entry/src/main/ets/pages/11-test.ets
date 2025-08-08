@Entry
@Component
struct Index {
  @State message: string = 'Hello World';

  build() {
    Column({ space: 5 }) {
      Text('小说简介')
        .width('100%')
        .height(40)
      Text('都市')
        .width(50)
        .height(30)
        .backgroundColor(Color.Orange)
      Text('生活')
        .width(50)
        .height(30)
        .backgroundColor(Color.Pink)
      Text('情感')
        .width(50)
        .height(30)
        .backgroundColor(Color.Yellow)
    }
    .width('100%')
    .height(100)
    .backgroundColor(Color.Gray)
    .align(Alignment.Center)
  }
}
