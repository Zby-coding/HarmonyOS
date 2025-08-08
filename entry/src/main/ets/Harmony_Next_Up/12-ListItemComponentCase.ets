@Entry
@Component
  /**
   * List组件
   * 列表包含一系列相同宽度的列表项。适合连续、多行呈现同类数据，例如图片和文本。
   *
   * 支持ListItem、ListItemGroup子组件，支持渲染控制类型
   * （if/else、ForEach、LazyForEach和Repeat）。
   *
   * 属性:
   *    divider(value: ListDividerOptions | null)
   *    设置ListItem分割线样式，默认无分割线。
   *    List的分割线画在主轴方向两个子组件之间，第一个子组件上方和最后一个子组件下方不会绘制分割线。
   *    多列模式下，ListItem与ListItem之间的分割线起始边距从每一列的交叉轴方向起始边开始计算，
   *    单列模式从List交叉轴方向起始边开始计算。
   *
   *    ListItem设置多态样式时，被按压的子组件上下的分割线不绘制。
   *
   */
struct ListItemComponent {
  @Builder
  itemBuilder(text: string) {
    Text(text)
      .margin(10)
      .fontSize(20)
      .fontWeight(700)
      .width('95%')
      .height(40)
      .backgroundColor('#ccc')
  }

  @Builder
  contactBuilder(name: string, contact: ResourceStr, color: Color) {
    ListItem() {
      Row({ space: 10 }) {
        Image(contact)
          .width(40)
          .height(40)
          .fillColor(color)
          .margin(10)
        Text(name)
          .fontSize(20)
          .margin({ left: 10 })
      }
    }
  }

  build() {
    Column() {
      List() {
        ListItemGroup({ header: this.itemBuilder('A'), space: 20 }) {
          this.contactBuilder('艾嘉', $r('app.media.ic_contact'), Color.Orange)
          this.contactBuilder('安安', $r('app.media.ic_contact'), Color.Blue)
          this.contactBuilder('Anglela', $r('app.media.ic_contact'), Color.Pink)
        }
        .divider({
          strokeWidth: 1,
          color: '#ccc',
          startMargin: 50,
          endMargin: 10
        })

        ListItemGroup({ header: this.itemBuilder('B'), space: 20 }) {
          this.contactBuilder('贝拉', $r('app.media.ic_contact'), Color.Orange)
          this.contactBuilder('贝贝', $r('app.media.ic_contact'), Color.Blue)
          this.contactBuilder('霸天', $r('app.media.ic_contact'), Color.Pink)
        }
        .divider({
          strokeWidth: 1,
          color: '#ccc',
          startMargin: 50,
          endMargin: 10
        })
      }
    }
    .width('100%')
  }
}