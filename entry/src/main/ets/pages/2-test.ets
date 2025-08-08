
@Entry
@Component
struct Index {
  @State message: string = 'Hello World';

  build() {
    Column({space:5}){
      Row(){
        Text('小说简介')
          .width('100%')
          .height(40)
      }
      Column(){
        Row(){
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
        .alignItems(VerticalAlign.Top)
      }
      .width('100%')
      .alignItems(HorizontalAlign.Start) // 确保子Row水平对齐
    }
    .align(Alignment.Top)
  }
}
