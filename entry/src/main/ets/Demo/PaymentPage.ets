import sendableColorSpaceManager from '@ohos.graphics.sendableColorSpaceManager'

@Entry
@Component
struct PaymentPage {
  build() {
    Column() {
      // 顶部固定区域
      Row() {
        Text('缴费记录')
          .fontSize(20)
          .fontColor(Color.White)
          .fontWeight(FontWeight.Bold)
          .textAlign(TextAlign.Center)
          .padding(5)
      }
      .width('100%')
      .justifyContent(FlexAlign.Center)
      .height(40)
      .backgroundColor('#EF4444')
      .margin({ bottom: 10 })

      Column() {
        Column() {
          Row() {
            Text('订单号:202402893751')
              .backgroundColor(Color.Black)
              .textAlign(TextAlign.Start)
              .fontColor('#BABDC3')
              .margin({left:10,top:5})
              .layoutWeight(1)
            Image($r('app.media.ic_tag'))
              .width(20)
              .height(20)
              .margin({top:5,right:10})
            Text('支付成功')
              .margin({top:5,right:10,left:40})
              .width(75)
              .height(30)
              .textAlign(TextAlign.Center)
              .borderRadius(15)
              .backgroundColor('#94DDAC')
          }
          .width('100%')
          .justifyContent(FlexAlign.Start)
          Row(){
            Text('四级信用管理师认证考试')
              .fontWeight(FontWeight.Bolder)
              .margin({left:10,top:5})
              .textAlign(TextAlign.Start)
          }
          .justifyContent(FlexAlign.Start)
          .width('100%')
        }
        .width('95%')
        .height(110)
        .borderRadius(15)
        .backgroundColor(Color.Blue)
      }
      .width('100%')
      .height('100%')
      .backgroundColor(Color.Pink)
    }
  }
}
