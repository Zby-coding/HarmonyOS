export interface IParam {
  msg: string
}

@Component
export default struct son2 {
  pathStack: NavPathStack = new NavPathStack()

  build() {
    NavDestination() {
      Column() {
        Text('这是son2的页面')
        Button('点我返回')
          .onClick((event: ClickEvent) => {
            this.pathStack.pop()
          })
      }
      .width('100%')
      .height('100%')
      .backgroundColor(Color.Orange)
    }
    .onReady((ctx) => {
      this.pathStack = ctx.pathStack
      AlertDialog.show({ message: (ctx.pathInfo.param as IParam).msg })
    }).onShown(() => {
      AlertDialog.show({ message: JSON.stringify(this.pathStack.getParamByName('son1')[0]) })
    })
  }
}