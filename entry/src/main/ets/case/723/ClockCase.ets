@Entry
@Component
struct Date01 {
  @State date: Date = new Date()

  getWeek(weekNum: number): string {
    switch (weekNum) {
      case 0:
        return '周日'
      case 1:
        return '周一'
      case 2:
        return '周二'
      case 3:
        return '周三'
      case 4:
        return '周四'
      case 5:
        return '周五'
      case 6:
        return '周六'
      default:
        return ''
    }
  }

  build() {
    Column() {
      Column() {
        Text('`${}`年 3 月 24 日 周日')
        Text(`${this.date.getFullYear()}年 ${this.date.getMonth() +
          1} 月 ${this.date.getDate()} 日 ${this.getWeek(this.date.getDay())}`)
          .fontColor(Color.White)
          .fontSize(20)
        Stack() {
          Row({ space: 10 }) {
            Text(`${this.date.getHours().toString().padStart(2, '0')}`)
              .textStyle()
            Text(`${this.date.getMinutes().toString().padStart(2, '0')}`)
              .textStyle()
            Text(`${this.date.getSeconds().toString().padStart(2, '0')}`)
              .textStyle()
          }
          .onAppear(() => {
            setInterval(() => {
              this.date = new Date()
            }, 1000)
          })

          Divider()
            .strokeWidth(2)
            .color(Color.Black)
        }
        .padding(10)

        Text('Stay hungry,Stay foolish')
          .fontColor(Color.White)
          .fontSize(18)
      }

    }
    .width('100%')
    .height('100%')
    .backgroundColor(Color.Black)
    .justifyContent(FlexAlign.Center)
  }
}


@Extend(Text)
function textStyle() {
  .width(100)
  .height(100)
  .backgroundColor('#191919')
  .borderRadius(10)
  .textAlign(TextAlign.Center)
  .fontColor(Color.White)
  .fontSize(70)
  .fontWeight(900)
}