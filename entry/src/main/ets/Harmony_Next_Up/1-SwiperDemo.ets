/**
 * 知识点
 *
 * 容器组件
 * 对子组件进行轮播显示
 * 若设置自身属性，则在轮播过程中均已设置尺寸生效
 * 若自身属性未设置，子组件设置了宽高，则以子组件设置的宽高为准
 * swiper()通过设置autoplay属性控制自动轮播
 * 轮播方向 true:水平
 *        false:垂直
 *
 * 导航点样式 默认和导航点箭头（indicator）
 *    -- 圆点指示器   DotIndicator
 *                  间距不支持百分比
 *    -- 数字指示器   DigitIndicator
 *    -- 箭头指示器   ArrowIndicator
 *
 * 页面切换方式
 * 1.实例化控制器
 * 2.设置swiper
 * 3.调用控制器方法
 *
 * 核心方法
 * showNext()
 * showPrevious()
 *
 *
 */


@Entry
@Component
struct SwiperDemo {
  @State message: string = 'Hello World';
  @State currentTabIndex: number = 0; // 当前选中的tab索引

  build() {
    Column() {
      Swiper() {
        Text('0')
          .textAlign(TextAlign.Center)
          .backgroundColor(Color.Red)
          .fontColor(Color.White)
          .fontSize(30)
        Text('1')
          .textAlign(TextAlign.Center)
          .backgroundColor(Color.Orange)
          .fontColor(Color.White)
          .fontSize(30)
        Text('2')
          .textAlign(TextAlign.Center)
          .backgroundColor(Color.Yellow)
          .fontColor(Color.White)
          .fontSize(30)
      }
      .width('100%')
      .height(100)
      // 自动播放
      .autoPlay(true)
      // 间隔2s
      .interval(2000)
      // 设置纵向滑动
      .vertical(true)
      // 调整导航点为数字
      // .indicator(Indicator.digit())
      .indicator(Indicator.dot()
        // 设置颜色
        .selectedColor(Color.White)
        // 设置选中宽度
        .selectedItemWidth(30)
        // 选中高度
        .selectedItemHeight(4)
        // 默认宽度
        .itemWidth(10)
        // 默认高度
        .itemHeight(4)
      )}
  }
}