import { IParam } from './son'

@Entry
@Component
struct Parent {
  pathStack: NavPathStack = new NavPathStack()

  // @Builder
  // routerMap(name: string) {
  //   if (name == 'son1') {
  //     son1()
  //   }
  // }

  build() {
    Navigation(this.pathStack) {
      Column() {
        Text('我是父容器')
          .width('100%')
        Button('点我跳转')
          .onClick((event: ClickEvent) => {
            this.pathStack.pushPath({ name: 'son1', param: { msg: '这是Parent的参数' } as IParam })
          })
      }
      .backgroundColor(Color.Pink)
      .width('100%')
      .height('100%')
    }
    // .navDestination(this.routerMap)
    .hideToolBar(true)
  }
}