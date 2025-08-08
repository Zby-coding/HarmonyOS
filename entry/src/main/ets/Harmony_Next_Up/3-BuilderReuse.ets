/**
 * 结构重用:
 * @Extends:扩展公共组件（样式、时间）
 *         只能定义在全局 可传参数
 * @Styles:抽取通用属性、事件
 *         可定义在全局或组件内 不能传参数
 * @Builder:自定义构建函数（结构、样式、组件）
 *      1. 定义在组件内部不需要使用function关键字来定义
 *      2.全局/组件内 可传参数
 */

/**
 * 语法
 *
 * // 只能定义在全局
 * @Extend(组件名)
 * function 函数名(param1...){
 * .属性()
 * .事件(()=>{
 *  })
 * }
 *  // 使用
 * 组件{}
 *  .函数名(param1...)
 */
//全局Builder
@Builder
function navItem(icon: ResourceStr, text: string) {
  Column({ space: 10 }) {
    Image(icon)
      .width('80%')
    Text(text)
  }
  .width('25%')
  .onClick(() => {
    AlertDialog.show({
      message: '点了' + text
    })
  })
}

@Entry
@Component
struct BuilderReuse {
  @State message: string = '@Builder'

  build() {
    Column({ space: 20 }) {
      Text(this.message)
        .fontSize(30)
      Row() {
        Row() {
          // 全局
          navItem($r('app.media.ic_ali'), '阿里拍卖')
          navItem($r('app.media.ic_cainiao'), '菜鸟')
          //局部
          this.navItem($r('app.media.ic_farm'), '粑粑农场')
          this.navItem($r('app.media.ic_drug'), '阿里药房')
        }
      }
    }
    .width('100%')
    .height('100%')
  }
  @Builder
  navItem(icon: ResourceStr, text: string) {
    Column({ space: 10 }) {
      Image(icon)
        .width('80%')
      Text(text)
    }
    .width('25%')
    .onClick(() => {
      AlertDialog.show({
        message: '点了' + text
      })
    })
  }
}