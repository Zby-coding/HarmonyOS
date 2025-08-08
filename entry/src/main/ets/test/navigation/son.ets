export interface IParam {
  msg: string
}

@Component
export default struct son1 {
  pathStack: NavPathStack = new NavPathStack()

  build() {
    NavDestination() {
      Column() {
        Text('这是son1的页面')
        Button('点我返回')
          .onClick((event: ClickEvent) => {
            this.pathStack.pop(true)
          })
      }
      .width('100%')
      .height('100%')
      .backgroundColor(Color.Blue)
    }
    .onReady((ctx) => {
      this.pathStack = ctx.pathStack
      AlertDialog.show({ message: (ctx.pathInfo.param as IParam).msg })
    }).onShown(() => {
      AlertDialog.show({ message: JSON.stringify(this.pathStack.getParamByName('son1')[0]) })
    })
  }
}

@Builder
function sonBuilder() {
  son1()
}