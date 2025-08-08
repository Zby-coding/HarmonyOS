@Entry
@Component
struct AnimationCase_1 {
  images: ImageFrameInfo[] = [
    { src: $r("app.media.ic_yuan_star") },
    { src: $r("app.media.ic_star_Xuan") },
    { src: $r("app.media.ic_suo") },
    { src: $r("app.media.ic_yuan_star") }
  ]
  @State angle: number = 0
  @State scaleXY: number = 1
  @State offsetX: number = 0
  @State offsetY: number = 0

  build() {
    Column({ space: 50 }) {
      Row() {
        Text('动画演示')
          .fontColor(Color.White)
          .textAlign(TextAlign.Center)
      }
      .backgroundColor('#6367EF')
      .width('100%')

      ImageAnimator()
        .animatorFancy()
        .images(this.images)

      //按钮控制区域
      Row() {
        Button('旋转')
          .rotate({ angle: this.angle })
          .onClick(() => {
            animateTo({ duration: 1000, curve: Curve.Linear, iterations: -1 }, () => {
            })
            this.angle += 90
          })
        Button('缩放')
          .scale({ x: this.scaleXY, y: this.scaleXY })
          .onClick(() => {
            animateTo({ duration: 600, curve: Curve.EaseInOut }, () => {
              this.scaleXY = this.scaleXY === 1 ? 1.5 : 1
            })
          })

        Button('位移')
          .translate({ x: this.offsetX, y: this.offsetY })
          .onClick(() => {
            animateTo({ duration: 600, curve: Curve.Friction }, () => {
              this.offsetX = 100
              this.offsetY = 50
            })
          })
      }
    }
    .width('100%')
    .height('100%')
    .justifyContent(FlexAlign.Center)
  }

  @Styles
  animatorFancy(){
    .width(200)
    .aspectRatio(2)
    .padding(10)
    .borderRadius(10)
  }
}
