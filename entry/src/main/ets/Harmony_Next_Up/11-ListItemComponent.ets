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
  headerBuilder() {
    Text('我是头部headerBuilder')
  }

  @Builder
  footerBuilder() {
    Text('我是尾部footerBuilder')
  }

  build() {
    Column() {
      List() {
        ListItemGroup({ header: this.headerBuilder(), footer: this.footerBuilder(), space: 20 }) {
          ListItem() {
            Text('我是第一部分的内容')
              .backgroundColor(Color.Orange)
          }

          ListItem() {
            Text('我是第二部分的内容')
              .backgroundColor(Color.Pink)
          }
        }
        .divider({
          strokeWidth: 2,
          color: Color.Black,
          startMargin: 10,
          endMargin: 10
        })
      }

    }
    .width('100%')
  }
}