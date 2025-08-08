interface IBuilder {
  msg: string
  num: number
}

@Entry
@Component
struct BuilderTest {
  @State text: IBuilder = { msg: 'hello world', num: 0 }
  @State num: number = 0

  /**
   * 引用类型
   * @param msg
   * @param num
   */
  @Builder
  builder(msg: IBuilder, num: IBuilder) {
    Text(this.text.msg)
      .fontSize(20)
      .fontColor(Color.Black)
    Text(this.text.num.toString())
      .fontSize(20)
      .fontColor(Color.Pink)
  }

  /**
   * 基本类型状态变量更新不会驱动ui更新
   * @param num
   */
  @Builder
  builder2(num: number) {
    Text(this.text.num.toString())
      .fontSize(20)
      .fontColor(Color.Pink)
  }

  /**
   * 当自定义构建函数中，有多个形参时，状态变量更新不会驱动ui更新
   * @param message
   * @param num
   */
  @Builder
  builder3(message: IBuilder, num: number) {
    Text(message.msg)
      .fontSize(20)
      .fontColor(Color.Black)
    Text(num.toString())
      .fontSize(20)
      .fontColor(Color.Pink)
  }

  build() {
    Column({ space: 10 }) {
      this.builder(this.text, this.text)
      Button('点我').onClick((event: ClickEvent) => {
        this.text.msg = '我被点击了'
        this.text.num = this.text.num + 1
      })
      Divider()
        .strokeWidth(1)
        .color(Color.Black)
      this.builder2(this.num)
      Button('点我').onClick((event: ClickEvent) => {
        this.num = this.num + 1
      })
      Divider()
        .strokeWidth(1)
        .color(Color.Black)
      this.builder3(this.text, this.num)
      Button('点我').onClick((event: ClickEvent) => {
        this.text.msg = '我被builder3的按钮点击了'
        this.num = this.num + 1
      })
    }
  }
}
