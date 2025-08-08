@Component
export struct ClockUtil {
  @State date: Date = new Date()

  build() {
    Stack() {
      Row({ space: 3 }) {
        Text(`${this.date.getHours().toString().padStart(2, '0')}`)
          .textStyle()
        Text('时')
          .fontSize(8)
        Text(`${this.date.getMinutes().toString().padStart(2, '0')}`)
          .textStyle()
        Text('分')
          .fontSize(8)
        Text(`${this.date.getSeconds().toString().padStart(2, '0')}`)
          .textStyle()
        Text('秒')
          .fontSize(8)
      }
      .onAppear(() => {
        setInterval(() => {
          this.date = new Date()
        }, 1000)
      })
    }
  }
}

@Extend(Text)
function textStyle() {
  .width(20)
  .height(25)
  .backgroundColor('#191919')
  .borderRadius(3)
  .textAlign(TextAlign.Center)
  .fontColor(Color.White)
  .fontSize(10)
  .fontWeight(900)
}