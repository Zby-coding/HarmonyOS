/**
 * 属性动画
 *
 * 组件的某些通用属性变化时，可以通过属性动画实现渐变过渡效果，
 * 提升用户体验。
 *
 * 提供全局animateTo显式动画接口来指定由于闭包代码导致的状态变化插入过渡动效。
 * 同属性动画，布局类改变宽高的动画，内容都是直接到终点状态，例如文字、Canvas
 * 的内容等，如果要内容跟随宽高变化，可以使用renderFit属性配置。
 *
 * 多个组件变化 可以用animationTo
 */
@Entry
@Component
struct SideBarContainerDemo {
  @State W: number = 100
  @State H: number = 100
  @State bgColor: Color = Color.Pink
  @State y: number = 0

  build() {
    Column() {
      Text('属性动画')
        .fontSize(30)
      Text('')
        .width(100)
        .backgroundColor(this.bgColor)
        .height(this.H)
        .margin({ top: 100, bottom: 100 })
        // 平移
        .translate({ x: 0, y: this.y })
        .animation({
          duration: 1000,
          delay: 1000,
          iterations: 5, //循环播放
          playMode: PlayMode.Alternate,
          onFinish: () => {
            // 动画播放完成时的业务
            AlertDialog.show({ message: '动画播放完成' })
          }
        })
      Button('按钮').onClick(() => {
        this.bgColor = Color.Orange
        this.W = 200
        this.H = 200
        this.y = 50
      })
    }
    .width('100%')
    .height('100%')
  }
}