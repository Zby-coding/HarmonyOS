@Entry
@Component
struct RelativeContainerTest {
  @State msg: string = "hello world"

  build() {
    RelativeContainer() {
      Text(this.msg)
        .fontColor(Color.Black)
        .fontSize(50)
        .alignRules({
          center: { anchor: '__container__', align: VerticalAlign.Center },
          middle: { anchor: '__container__', align: HorizontalAlign.Center },
        })
    }
    .width('100%')
    .height('100%')
  }
}