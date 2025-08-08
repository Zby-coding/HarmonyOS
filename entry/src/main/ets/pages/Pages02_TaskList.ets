import { TaskStatistics } from '../pages/view/TaskStatistics.ets';
import { TaskItem } from '../pages/view/TaskItem.ets';

@Entry
@Component
struct Pages02_TaskList {
  @State message: string = 'Hello World';
  scroll: Scroller = new Scroller()

  build() {
    Stack({ alignContent: Alignment.BottomEnd }) {
      /**
       * column默认垂直方向为主轴，水平方向为侧轴
       * row默认水平方为主轴，垂直方向为侧轴
       * 元素放到这两个容器中，子元素会在侧轴水平居中
       *
       * column指定space为参数，可将容器内部的组件间距按照设置的值均分
       */
      Column() {
        /**
         * 文本撑开容器
         *    布局单位问题:
         *      在布局中，采用px作为尺寸参考单位(物理像素)
         *      逻辑像素:在布局时，底层针对物理像素和屏幕尺寸关系进行转化的中间层
         *      分辨率:代表在屏幕上布局了多少像素点
         *      在鸿蒙中，提出新的单位进行布局
         *        官方单位:   px:物理像素(value动态变化)。
         *                      预览器默认像素1080px
         *                      如果盒子为100px,默认参考1080px布局
         *                  vp:屏幕密度相关像素(推荐单位)。
         *                      以屏幕的实际大小为参考布局(当前)。减少屏幕密度对布局的影响
         *                      1vp = 1080px/屏幕密度
         *                      1vp = 3px
         *                  fp:逻辑像素。
         *                     字体大小相关像素参考单位。
         *                     随系统字体的变化而变化
         *                     以屏幕的逻辑像素为参考布局。1fp = 1080px/屏幕逻辑像素
         *                  lpx:vp设置的宽度的一半
         *
         *                  想换转换:
         *                        interface()函数
         *                        eg: px2vp vp2px
         *
         * 弹性布局：
         *      设置主轴垂直方向 .justifyContent(FlexAlign.Start)
         *      设置侧轴方向     .alignItems(FlexAlign.Center)
         *      设置侧轴方向     .alignItems(Vertical.Center)
         */
        Text('你好! 小王')
          .fontSize(30)
          .fontWeight(FontWeight.Bold)/**
           * 配置颜色 颜色 可以使用洗笔进行颜色的选择:
           *    单词(系统支持基础颜色)
           *    16进制
           *    枚举
           *    rgb 示例:rgb(255,255,255)
           */
          .fontColor('#12175e')
          .align(Alignment.Top)
          .offset({ y: -30 })
        Text('让每天的工作效率提高')
          .fontSize(14)
          .fontColor(Color.Grey)
          .offset({ y: -20 })
        Text('我的计划')
          .fontColor($r('app.color.text_color'))
          .fontSize(26)
          .offset({ y: -10 })
          .fontWeight(700)
        /**
         * 模块二
         * 显示我的任务列表
         */
        TaskStatistics()

        /**
         * 模块三
         * 当天任务列表
         */
        Column() {
          Row() {
            Text('今天任务')
              .fontColor($r('app.color.text_color'))
              .fontSize(26)
              .fontWeight(FontWeight.Bold)
              .margin({ top: 10 })
            Text('查看更多')
              .fontSize(14)
              .fontColor($r('app.color.text_color'))
          }
          .alignItems(VerticalAlign.Bottom)
          .justifyContent(FlexAlign.SpaceBetween)
          .width('100%')
        }
        .margin({ bottom: 10 })
        .width('100%')

        Scroll(this.scroll) {
          TaskItem()
        }
        .scrollable(ScrollDirection.Vertical)
        .scrollBar(BarState.Auto)
        .height('40%')
        .width('100%')
        // 弹簧效果
        .edgeEffect(EdgeEffect.Spring)

      }
      .alignItems(HorizontalAlign.Start)
      .expandSafeArea([SafeAreaType.SYSTEM], [SafeAreaEdge.TOP, SafeAreaEdge.BOTTOM])
      .width("100%")
      .height("100%")
      // 英文单词 rgb 16进制
      .backgroundColor('#f1f3f5')
      /**
       * 内边距 指定方向或否全部方向
       */
      .padding(10)

      /**
       * Stack()
       * 层叠布局组件，实现子元素在之乡的布局控件中，
       * 重叠在一起渲染
       *
       * zIndex控制层级（加在子组件上），值越大 层级越高
       */
      Stack() {
        Image($r('app.media.ellipse_252_u839'))
          .width(40)
        Image($r('app.media.jiahaobaise'))
          .width(20)
      }
      .margin({ right: 15 })

    }
  }
}

/**
 * scroll滚动组件
 * 支持水平/垂直方向的滚动 参数可有可无
 *
 * onWillScroll()中传入的回调函数，拿到的滑动距离不是真正的移动距离，
 * 而是根据摩擦系数，惯性时间，按压时间，去预测计算的
 *
 * onDidScroll()真实的滑动距离
 *
 * scrollTo() 滚动到指定位置
 * scrollBy() 滚动指定距离
 */