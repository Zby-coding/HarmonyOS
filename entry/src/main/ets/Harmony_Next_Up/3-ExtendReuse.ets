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


@Entry
@Component
struct ExtendReuse {
  build() {
    Column() {
      Swiper(){
        Text('1')
          .textExtend(Color.Red,'轮播图1')
        Text('2')
          .textExtend(Color.Pink,'轮播图2')

        Text('3')
          .textExtend(Color.Yellow,'轮播图3')
      }
      .width('100%')
      .height(120)
      .autoPlay(true)
    }
  }
}
// 只能定义在全局
@Extend(Text) function textExtend(color:Color,msg:string){
  .textAlign(TextAlign.Center)
  .backgroundColor(color)
  .fontColor(Color.Orange)
  .fontSize(30)
  .onClick(()=>{
    AlertDialog.show({
      message:msg
    })
  })
}
