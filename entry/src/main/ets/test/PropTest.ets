@Entry
@Component
struct PropParentTest {
  @State
  @Watch('change')
  /**
   * watch只能监听被状态管理修饰器装饰的变量
   */
  count: number = 10

  change() {
    console.log('我监听到状态发生变化了');
  }

  build() {
    Column() {
      Text(this.count.toString())
      Button('点击增加')
        .onClick(() => {
          this.count++
        })
      // 将count的值绑定到子组件上,不需要通过引用传递
      PropChildTest({ count: this.count })
    }
  }
}

@Component
struct PropChildTest {
  @Prop count: number

  build() {
    Column() {
      Text(this.count.toString())
      if (this.count > 0) {
        Button('点击减一')
          .onClick(() => {
            this.count--
          })
      }
    }
  }
}