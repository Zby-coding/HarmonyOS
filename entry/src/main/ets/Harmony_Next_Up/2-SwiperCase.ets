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
struct SwiperCase {
  controller:SwiperController = new SwiperController()
  @State message: string = 'Hello World';
  @State currentTabIndex: number = 0; // 当前选中的tab索引

  build() {
    Column() {
      Swiper(this.controller) {
        Column() {
          Image($r("app.media.ic_wuKong"))
            .objectFit(ImageFit.Contain) // 保持图片比例
        }
        .width('100%')
        .justifyContent(FlexAlign.Center)

        Column() {
          Image($r("app.media.ic_jiangshi"))
            .objectFit(ImageFit.Contain) // 保持图片比例
        }
        .width('100%')
        .justifyContent(FlexAlign.Center)
        Column() {
          Image($r("app.media.ic_MM"))
            .objectFit(ImageFit.Contain) // 保持图片比例
        }
        .width('100%')
        .justifyContent(FlexAlign.Center)
        Column() {
          Image($r("app.media.ic_girl"))
            .objectFit(ImageFit.Contain) // 保持图片比例
        }
        .width('100%')
        .justifyContent(FlexAlign.Center)
      }
      .width('50%')
      .height(120)
      // 自动播放
      .autoPlay(true)
      // 间隔2s
      .interval(2000)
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
      )
      Row(){
        Button('上一页')
          .onClick(()=>{
            this.controller.showPrevious()
          })
        Button('下一页')
          .onClick(()=>{
            this.controller.showNext()
          })
      }
    }
    .justifyContent(FlexAlign.Center)
  }
}