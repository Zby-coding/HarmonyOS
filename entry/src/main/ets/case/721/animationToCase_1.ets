@Entry
@Component
struct AnimationCase_1 {
  @State widthSize: number = 70
  @State heightSize: number = 70
  @State rotateAngle: number = 0
  @State readonly INIT_ROTATE: number = 0
  @State readonly INIT_SCALE: number = 1
  @State readonly INIT_X: number = 1
  @State scaleX: number = 1
  @State scaleY: number = 1
  @State scaleXY: number = 1
  @State translateX: number = 0
  @State flag: boolean = true

  build() {
    Column() {
      // 动画演示
      Row() {
        Text('动画演示')
          .textAlign(TextAlign.Center)
          .fontSize(20)
          .fontColor(Color.White)
      }
      .width('100%')
      .height(50)
      .justifyContent(FlexAlign.Center)
      .backgroundColor('#6367EF')

      // 属性动画
      Column() {
        Row() {
          Text('属性动画')
            .fontWeight(FontWeight.Bold)
            .fontSize(20)
        }
        .width('100%')
        .height(70)
        .layoutWeight(1)
        .offset({ left: 10 })
        .margin(10)
        .justifyContent(FlexAlign.Start)
        .alignItems(VerticalAlign.Top)
        .backgroundColor(Color.White)

        // 图片
        Row() {
          Image($r('app.media.ic_yuan_star'))
            .width(70)
            .height(70)
            .borderRadius(10)
            .rotate({ angle: this.rotateAngle })
            .scale({ x: this.scaleX, y: this.scaleY })
            .translate({ x: this.translateX })
        }


        // 按钮
        Row() {
          Button('旋转')
            .borderRadius(5)
            .fontColor(Color.White)
            .fontSize(20)
            .onClick(() => {
              animateTo({
                duration: 1000,
                curve: Curve.EaseInOut,
                onFinish: () => {
                  // 可选：动画结束后复位，便于再次点击
                  this.rotateAngle = 0
                }
              }, () => {
                this.rotateAngle += 45
              })
            })
          Button('缩放')
            .backgroundColor('#6367EF')
            .borderRadius(5)
            .fontColor(Color.White)
            .fontSize(20)
            .onClick(() => {
              animateTo({
                duration: 1000,
                curve: Curve.EaseInOut,
                onFinish: () => {
                  // 可选：动画结束后复位，便于再次点击
                  this.scaleX = 1
                  this.scaleY = 1
                }
              }, () => {
                this.scaleX = 1.5
                this.scaleY = 1.5
              })
            })

          Button('位移')
            .backgroundColor('#6367EF')
            .borderRadius(5)
            .fontColor(Color.White)
            .fontSize(20)
            .onClick(() => {
              animateTo({
                duration: 1000,
                curve: Curve.EaseInOut,
                onFinish: () => {
                  // 可选：动画结束后复位，便于再次点击
                  this.translateX = 50

                }
              }, () => {
                this.translateX = 1

              })
            })
          Button('重置')
            .backgroundColor('#6367EF')
            .borderRadius(5)
            .fontColor(Color.White)
            .fontSize(20)
            .onClick(() => {
              animateTo({ duration: 300 }, () => {
                // 全部复位到初始值
                this.rotateAngle = 0
                this.scaleX = 1
                this.scaleY = 1
                this.translateX = 0
              })
            })
        }
        .justifyContent(FlexAlign.SpaceEvenly)
        .width('100%')
        .height(120)
      }
      .width('100%')
      .height(250)

      // 显式动画
      Column() {
        Row() {
          Text('显式动画')
            .fontWeight(FontWeight.Bold)
            .fontSize(20)
        }
        .width('100%')
        .height(70)
        .layoutWeight(1)
        .offset({ left: 10 })
        .margin(10)
        .justifyContent(FlexAlign.Start)
        .alignItems(VerticalAlign.Top)
        .backgroundColor(Color.White)

        // 图片
        Row() {
          Image($r('app.media.ic_heart'))
            .width(70)
            .height(70)
            .borderRadius(10)
            .rotate({ angle: this.rotateAngle })
            .scale({ x: this.scaleX, y: this.scaleY })
            .translate({ x: this.translateX })
        }


        // 按钮
        Row() {
          Button('开始动画')
            .borderRadius(5)
            .fontColor(Color.White)
            .fontSize(20)
            .onClick(() => {
              animateTo({
                duration: 800,
                curve: Curve.EaseInOut
              }, () => {
                this.rotateAngle = 360 // 目标值
                this.scaleX = 1.5
                this.translateX = 100
              })
            })
          Button('重置')
            .backgroundColor('#6367EF')
            .borderRadius(5)
            .fontColor(Color.White)
            .fontSize(20)
            .onClick(() => {
              animateTo({ duration: 300 }, () => {
                // 全部复位到初始值
                this.rotateAngle = this.INIT_ROTATE
                this.scaleX = this.INIT_SCALE
                this.translateX = this.INIT_X

              })
            })
        }
        .justifyContent(FlexAlign.SpaceEvenly)
        .width('100%')
        .height(120)
      }
      .width('100%')
      .height(250)
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#fff')
  }
}
