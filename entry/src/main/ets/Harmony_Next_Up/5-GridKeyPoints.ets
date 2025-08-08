/**
 * grid 网格布局组件
 *    子组件必须为gridItem
 *    支持行列数自定义宽高、支持合并
 *    行和列分割的单元格所组成
 *    若设置宽高，则为自定义的值，如果没有设置宽高，则以父组件的宽高做自适应
 *
 *    设置行列数占比
 *       属性(单位:fr 行列数占比)
 *       rowTemplate 控制行数和尺寸占比
 *       columnTemplate 控制列数和尺寸占比
 *
 *    eg:计算器、wx小程序
 *
 *
 */

@Entry
@Component
struct SwipeCase {
  @State msg: string = '张淇乐';
  build() {
    Grid() {
      this.GridItemBuilder('1', Color.Blue)
      this.GridItemBuilder('2', Color.Blue)
      this.GridItemBuilder('3', Color.Blue)
      this.GridItemBuilder('4', Color.Blue)
      this.GridItemBuilder('5', Color.Blue)
      this.GridItemBuilder('6', Color.Blue)
      this.GridItemBuilder('7', Color.Blue)
      this.GridItemBuilder('8', Color.Blue)
      this.GridItemBuilder('9', Color.Blue)
    }
    // 行数占比 1:1:1
    .rowsTemplate('1fr 1fr 1fr')
    // 列数=数占比 1:1:1
    .columnsTemplate('1fr 1fr 1fr')
    // 行间距(忽略首尾间距)
    .rowsGap(10)
    // 列间距（忽略首尾）
    .columnsGap(10)
    .width('100%')
    .height(300)
  }

  // 全局定义
  @Builder GridItemBuilder(title: string, bgColor: ResourceColor) {
    GridItem() {
      Text(title)
        .fontColor(bgColor)
    }
    .backgroundColor(Color.Pink)
  }
}



