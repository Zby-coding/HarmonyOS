@Entry
@Component
struct LinkTestParent {
  @State num: number = 0

  build() {
    Column() {
      // 子组件需要传入num的引用
      LinkTestChild({ num:$num })
      Text(this.num.toString())
      Button('点击-1')
        .onClick((event: ClickEvent) => {
          this.num--
        })
    }
    .width('100%')
  }
}

@Component
struct LinkTestChild {
  @Link num: number

  build() {
    Column() {
      Text(this.num.toString())
      Button('点击+1')
        .onClick((event: ClickEvent) => {
          this.num++
        })

    }
    .width('100%')
  }
}
