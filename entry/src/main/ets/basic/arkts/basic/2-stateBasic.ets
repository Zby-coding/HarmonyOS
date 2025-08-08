/**
 * 使用状态管理可以构建一个动态的画面，用户与程序交互触发文本状态变更
 * 组件拥有变量，变量必须被装饰器装饰才可变为状态变量，状态变量的改变会引起ui的渲染刷新
 * 不使用状态，ui只能在初始化时渲染，后续将不会刷新
 */

// 常规变量
let num:string = '1'

@Entry
@Component
struct stateBasic {
  // 被状态装饰器装饰的变量成为状态变量
  // 必须设置初始值和类型
  @State name: string = '小明'
  build() {
    Column() {
      Text(num.toString())
        .onClick(()=>{
          num = '24'
          console.log('num = ' + num)
        })
      Text(this.name)
        .onClick(()=>{
          this.name = '张淇乐'
        })
    }
  }
}