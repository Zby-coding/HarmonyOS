@Entry
@Component
struct Index {
  @State message: string = 'Hello World';

  build() {
    Column({ space: 5 }) {
      Text('顶对齐')
        .fontSize(14)
        .textIndent(28)
        .backgroundColor(Color.Orange)
    }
  }
}
