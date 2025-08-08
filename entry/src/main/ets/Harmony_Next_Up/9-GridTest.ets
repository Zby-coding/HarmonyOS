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
 *    鸿蒙默认允许弹性容器内容溢出滚动。
 *
 *    设置滚动效果:
 *    1. 创建scroller 对象
 *    2. 将scroller对象绑定到grid容器上
 *    3. 调用scroller.scrollerPage()方法实现滚动效果，
 *       其中，next值设置为false为向上翻页
 *            next值设置为true为向下翻页
 *
 *    设置滚动条宽度、颜色、开启/关闭滚动条
 *
 *    ScrollBar 组件用于为可滚动容器（如 Scroll、List、Grid）
 *    提供滚动条视觉反馈和交互控制。
 *
 *    实现效果:
 *     1. 视觉反馈
 *     2. 交互增强
 *     3. 样式自定义
 *
 *
 *
 *    // 设置滚动条颜色
 *    .scrollBarColor(Color.Red)
 *    // 宽度
 *    .scrollBarWidth(10)
 *    // 是否开启
 *    .scrollBar(BarState.On)
 *
 *    Scroll组件
 *    1. 只能设置一个子组件
 *    2. 可以设置页面的滑动效果:
 *        当宽度超过scroll组件的宽度时，水平滚动
 *        当宽高度超过scroll组件的高度时，垂直滚动
 *    3. 可以设置滚动条的样式
 *
 *    Scroller控制器用法
 *    1. 创建scroller对象
 *    2. 将scroller对象绑定到scroll容器上
 *    3. 调用scroller.scrollEdge(Edge.top)
 *
 * onScroll(deprecated)
 * onScroll(event: (xOffset: number, yOffset: number) => void)
 * 滚动事件回调，返回滚动时水平、竖直方向偏移量，单位vp。
 * 触发该事件的条件：
 * 1、滚动组件触发滚动时触发，支持键鼠操作等其他触发滚动的输入设置。
 * 2、通过滚动控制器API接口调用。
 * 3、越界回弹。
 *
 *    eg:计算器、wx小程序
 *
 *
 */


@Entry
@Component
struct TaoBaoPage {
  //数据源
  list: string[] = Array.from({ length: 30 })
  scroller: Scroller = new Scroller()

  build() {
    Column() {
      Grid(this.scroller) {
        ForEach(this.list, (item: string, index: number) => {
          GridItem() {
            Text((index + 1).toString())
              this.ItemBuilder(index)
          }
          .padding(5)
          .height('30%')
          .width('25%')
        })
      }
      .columnsTemplate('1fr 1fr 1fr')
      .rowsGap(10)
      .width('100%')
      .height(300)
      .border({ width: 1 })
      .padding(5)
      // 设置滚动条颜色
      .scrollBarColor(Color.Red)
      // 宽度
      .scrollBarWidth(10)
      // 是否开启
      .scrollBar(BarState.On)

      ScrollBar({
        scroller: this.scroller,
        direction: ScrollBarDirection.Horizontal
      }) {
        Text()
          .width(40)
          .height(40)
          .backgroundColor(Color.Orange)
      }
      .width(200)
      .height(200)
      .backgroundColor(Color.Red)
    }
    .width('100%')
    .height('100%')
  }

  @Builder
  ItemBuilder(index: number) {
    Text((index + 1).toString())
      .backgroundColor('#0094ff')
      .width('100%')
      .height('100%')
      .fontSize(30)
      .fontColor(Color.White)
      .textAlign(TextAlign.Center)
  }
}

