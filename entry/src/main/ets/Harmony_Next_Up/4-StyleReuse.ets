/**
 * 结构重用:
 * @Extends:扩展组件（样式、时间）
 *         只能定义在全局 可传参数
 * @Styles:抽取通用属性、事件
 *         可定义在全局或组件内 不能传参数
 *
 * 语法:
 * 全局定义
 * @Styles function 函数名(){
 *    .通用属性()
 *    .通用事件(()=>{})
 * }
 *
 * 组件内定义
 * @Component
 * struct 组件名 {
 * // 组件内定义
 * @Styles function 函数名(){
 *    .通用属性()
 *    .通用事件(()=>{})
 *  }
 * }
 *
 * //使用
 * 组件().函数名()
 *
 * @Builder:自定义构建函数（结构、样式、组件）
 *      1. 定义在组件内部不需要使用function关键字来定义
 *      2.全局/组件内 可传参数
 */


@Entry
@Component
struct SwipeCase {
  @State msg: string = '@styles';
  @State bgColor: ResourceColor = Color.Gray;

  build() {
    Column({ space: 10 }) {
      Text(this.msg)
        .inlineStyles()
      Column() {
      }
      .inlineStyles()
      Button('按钮')
        .inlineStyles()
    }
    .width('100%')
    .height('100%')
  }
  @Styles
  inlineStyles(){
    .width(100)
    .height(100)
    .backgroundColor(this.bgColor)
    .onClick(() => {
      this.bgColor = Color.Orange
    })
  }
}
