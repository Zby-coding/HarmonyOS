@Entry
@Component
  /**
   * 弹性布局更有效的对容器中所占的子元素进行对齐、排列和进行空间的分配
   * 用于页面头部导航栏的均匀分布、页面框架的搭建和多行数据排列
   *
   * 基本使用:
   * Flex(参数对象){
   *    子组件1
   *    子组件2
   *    子组件3
   * }
   */

struct flex {
  build() {
    Column() {
      flexBasic()
      flexDirection()
      RowReverse()
    }
  }
}

@Styles
function layoutStyles() {
  .width('100%')
  .height(200)
  .backgroundColor('#ccc')
}

/**
 * 在弹性布局中，默认的布局方式是水平布局，但是我们可以设置
 * Direction来决定主轴方向，从而控制子元素的排列
 */
@Component
struct flexDirection {
  build() {
    // 垂直方向从起始段开始排列
    Flex({ direction: FlexDirection.Column }) {
      Text('1')
        .width('33%')
        .height(30)
        .backgroundColor(Color.Orange)
      Text('2')
        .width('33%')
        .height(30)
        .backgroundColor(Color.Pink)
      Text('3')
        .width('33%')
        .height(30)
        .backgroundColor(Color.Blue)
    }
    .layoutStyles()
  }
}

@Component
struct flexBasic {
  build() {
    Flex() {
      Text('1')
        .width('33%')
        .height(30)
        .backgroundColor(Color.Orange)
      Text('2')
        .width('33%')
        .height(30)
        .backgroundColor(Color.Pink)
      Text('3')
        .width('33%')
        .height(30)
        .backgroundColor(Color.Blue)
    }
    .layoutStyles()
  }
}

@Component
struct RowReverse {
  build() {
    Flex({direction:FlexDirection.RowReverse}) {
      Text('1')
        .width('33%')
        .height(30)
        .backgroundColor(Color.Orange)
      Text('2')
        .width('33%')
        .height(30)
        .backgroundColor(Color.Pink)
      Text('3')
        .width('33%')
        .height(30)
        .backgroundColor(Color.Blue)
    }
    .layoutStyles()
  }
}
