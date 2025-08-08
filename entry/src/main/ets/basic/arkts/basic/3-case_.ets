/**
 * 使用状态管理可以构建一个动态的画面，用户与程序交互触发文本状态变更
 * 组件拥有变量，变量必须被装饰器装饰才可变为状态变量，状态变量的改变会引起ui的渲染刷新
 * 不使用状态，ui只能在初始化时渲染，后续将不会刷新
 */


@Entry
@Component
struct case_ {
  // 被状态装饰器装饰的变量成为状态变量
  // 必须设置初始值和类型
  @State initVal: number = 8888
  @State initColor: string = '7e7e7e'

  build() {
    Column() {
      Column({ space: 8 }) {
        // 图片
        Image($r('app.media.duck'))
          .width('100%')
          .borderRadius({ topLeft: 6, topRight: 6 })
        // 标题文字
        Text('考眼力又来了你能看到几只鸭子？')
          .lineHeight(18)
          .fontSize(14)
          .padding({ left: 5, right: 5 })
        Row() {
          // 来源
          Text() {
            ImageSpan($r('app.media.glass'))
              .width(16)
              .margin({ right: 3 })
            Span('视野联行眼睛')
          }

          // 点赞
          Row({ space: 3 }) {
            Image($r('app.media.ic_like'))
              .width(14)
              .fillColor('7e7e7e')
            Text(this.initVal.toString())
              .fontSize(12)
              .fontColor(this.initColor)
          }
          .onClick(() => {
            this.initVal += 1
            this.initColor = '#f00'
          })
        }
        .width('100%')
        .justifyContent(FlexAlign.SpaceBetween)
      }
      .width('50%')
    }
    .padding(20)
  }
}