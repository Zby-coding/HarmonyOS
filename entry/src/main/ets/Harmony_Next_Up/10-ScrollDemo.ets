@Entry
@Component
struct ScrollDemo {
  /**
   * Scroll控制器实现代码滚动，获取滚动距离
   *
   * 核心步骤:
   *    1.实例化Scroller控制器
   *    2.绑定给Scroll
   *    3。调用控制器的方法实现滚动，通过控制器的属性获取滚动距离
   */
  scroller: Scroller = new Scroller()

  build() {
    Column() {
      Scroll(this.scroller){

      }
      Row(){
        Button('返回顶部')
          .onClick(() => {
            this.scroller.scrollEdge(Edge.Top)
          })
        Button('获取滚动距离')
          .onClick(()=>{
            const x = this.scroller.currentOffset().xOffset
            const y = this.scroller.currentOffset().yOffset
            // 模板字符串
            AlertDialog.show({message : `x:${x},y:${y}`})
          })
      }
    }
  }
}

