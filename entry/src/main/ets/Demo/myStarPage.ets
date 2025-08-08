@Entry
@Component
struct myStarPage {
  build() {
    Column() {
      Column() {
        // 顶部固定区域
        Row() {
          Image($r('app.media.ic_arrow_left'))
            .width(30)
            .height(30)
            .margin({
              left: 5,
              bottom: 15,
              top: 20,
              right: 70
            })
          Text('我的收藏')
            .fontSize(20)
            .fontColor(Color.White)
            .fontWeight(FontWeight.Bold)
            .align(Alignment.Center)
            .padding(5)
            .margin({left:30})
        }
        .width('100%')
        .height(40)
        .backgroundColor('#EF4444')

        // 内容区域
        Column() {
          Row({ space: 15 }) {
            Text('一般')
              .margin({ left: 20 })
              .fontSize(15)
              .width(50)
              .height(25)
              .borderRadius(5)
              .textAlign(TextAlign.Center)
              .fontColor(Color.Red)
              .backgroundColor('#FFE7E7')
            Text('简述原型链继承类。')
              .fontSize(15)
          }
          .backgroundColor(Color.White)
          .width('100%')
          .height(50)
          // 将Divider移出Row，作为同级元素
          Divider()
            .height(2)
            .color('#ccc')
          Row({ space: 15 }) {
            Text('简单')
              .margin({ left: 20 })
              .fontSize(15)
              .width(50)
              .height(25)
              .borderRadius(5)
              .textAlign(TextAlign.Center)
              .fontColor(Color.Green)
              .backgroundColor('#E3F3E5')
            Text('简述SPA单页应用与多页应用，并分别说出优缺点。')
              .textAlign(TextAlign.Start)
              .fontSize(15)
              .margin({right:20})
              .layoutWeight(1)
          }
          .backgroundColor(Color.White)
          .width('100%')
          .height(60)
          // 将Divider移出Row，作为同级元素
          Divider()
            .height(2)
            .color('#ccc')
          Row({ space: 15 }) {
            Text('一般')
              .margin({ left: 20 })
              .fontSize(15)
              .width(50)
              .height(25)
              .borderRadius(5)
              .textAlign(TextAlign.Center)
              .fontColor(Color.Red)
              .backgroundColor('#FFE7E7')
            Text('1111')
              .fontSize(15)
          }
          .backgroundColor(Color.White)
          .width('100%')
          .height(50)
          Divider()
            .height(2)
            .color('#ccc')
          Row({ space: 15 }) {
            Text('一般')
              .margin({ left: 20 })
              .fontSize(15)
              .width(50)
              .height(25)
              .borderRadius(5)
              .textAlign(TextAlign.Center)
              .fontColor(Color.Red)
              .backgroundColor('#FFE7E7')
            Text('21312')
              .fontSize(15)
          }
          .backgroundColor(Color.White)
          .width('100%')
          .height(50)
          Divider()
            .height(2)
            .color('#ccc')
          Row({ space: 15 }) {
            Text('一般')
              .margin({ left: 20 })
              .fontSize(15)
              .width(50)
              .height(25)
              .borderRadius(5)
              .textAlign(TextAlign.Center)
              .fontColor(Color.Red)
              .backgroundColor('#FFE7E7')
            Text('12121')
              .fontSize(15)
          }
          .backgroundColor(Color.White)
          .width('100%')
          .height(50)
          Divider()
            .height(5)
            .color('#ccc')
          Row({ space: 15 }) {
            Text('简单')
              .margin({ left: 20 })
              .fontSize(15)
              .width(50)
              .height(25)
              .borderRadius(5)
              .textAlign(TextAlign.Center)
              .fontColor(Color.Green)
              .backgroundColor('#E3F3E5')
            Text('(多选) 以下数据类型中，那些事Sendable类型？')
              .textAlign(TextAlign.Start)
              .fontSize(15)
              .layoutWeight(1)
          }
          .backgroundColor(Color.White)
          .width('100%')
          .height(60)
          .margin({ bottom: 2 })
          // 将Divider移出Row，作为同级元素
          Divider()
            .height(2)
            .color('#ccc')
          Row({ space: 15 }) {
            Text('困难')
              .margin({ left: 35 })
              .fontSize(15)
              .width(50)
              .height(25)
              .borderRadius(5)
              .textAlign(TextAlign.Center)
              .fontColor(Color.Orange)
              .backgroundColor('#FFF3E0')
            Text('(多选) 一个应用通常会包含多种功能，将这些功能组织在一起的方式有哪些？')
              .textAlign(TextAlign.Start)
              .fontSize(15)
              .layoutWeight(1)
          }
          .backgroundColor(Color.White)
          .width('100%')
          .height(60)
          .margin({ bottom: 2,right:30 })
          // 将Divider移出Row，作为同级元素
          Divider()
            .height(2)
            .color('#ccc')
          Row({ space: 15 }) {
            Text('一般')
              .margin({ left: 20 })
              .fontSize(15)
              .width(50)
              .height(25)
              .borderRadius(5)
              .textAlign(TextAlign.Center)
              .fontColor(Color.Red)
              .backgroundColor('#FFE7E7')
            Text('(多选) 以下哪种实现方式可实现文本字号动态调整？')
              .fontSize(15)
              .layoutWeight(1)
              .textAlign(TextAlign.Start)
              .margin({right:20})
          }
          .backgroundColor(Color.White)
          .width('100%')
          .height(60)
          Divider()
            .height(2)
            .color('#ccc')
          Row({ space: 15 }) {
            Text('简单')
              .margin({ left: 20 })
              .fontSize(15)
              .width(50)
              .height(25)
              .borderRadius(5)
              .textAlign(TextAlign.Center)
              .fontColor(Color.Green)
              .backgroundColor('#E3F3E5')
            Text('(多选) 以下代码片段哪几处违反了ArkTS规范？')
              .textAlign(TextAlign.Start)
              .fontSize(15)
              .layoutWeight(1)
          }
          .backgroundColor(Color.White)
          .width('100%')
          .height(60)
          .margin({ bottom: 2 })

        }
        .width('100%')
      }
    }
    .width('100%')
  }
}
