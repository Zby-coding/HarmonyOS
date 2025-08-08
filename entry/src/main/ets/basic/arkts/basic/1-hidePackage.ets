/**
 * 使用状态管理可以构建一个动态的画面，用户与程序交互触发文本状态变更
 * 组件拥有变量，变量必须被装饰器装饰才可变为状态变量，状态变量的改变会引起ui的渲染刷新
 * 不使用状态，ui只能在初始化时渲染，后续将不会刷新
 */

// 常规变量


@Entry
@Component
struct stateBasic {
  // 被状态装饰器装饰的变量成为状态变量
  // 必须设置初始值和类型
  @State opacityNum: number = 1

  build() {
    Column() {
      Image($r('app.media.hongbao'))
      Image($r('app.media.blank'))
        .width(16)
        .width(16)
        .backgroundColor('rgba(0,0,0,0.2)')
        .padding(3)
        .borderRadius(8)
        .position({ x: 0, y: 0 })
        .onClick(() => {
          this.opacityNum = 0
        })
    }
    .width(50)
    .height(50)
    .position({ x: '85%', y: '80%' })
    .opacity(this.opacityNum)
  }
}