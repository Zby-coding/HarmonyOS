@Entry
@Component
struct listDivider {
  build() {
    Column() {
      /**
       * list()是一个容器组件（可以行排或纵排），当子组件的尺寸超过父容器的总尺寸时，
       * 通过滑动可以实现让子组件滚动效果，在一个list组件中，必须有
       * 一个或多个listItem()子组件
       *
       * 默认是纵排，但可以通过.listDirection({Axis.Horizontal})设置轴线
       */
      List() {
        ListItem() {
          Text('文字')
            .width(100)
            .height(50)
            .backgroundColor(Color.Orange)
        }
        ListItem() {
          Text('文字')
            .width(100)
            .height(50)
            .backgroundColor(Color.Orange)
        }
        ListItem() {
          Text('文字')
            .width(100)
            .height(50)
            .backgroundColor(Color.Orange)
        }

        ListItem() {
          Text('文字')
            .width(100)
            .height(50)
            .backgroundColor(Color.Orange)
        }
        ListItem() {
          Text('文字')
            .width(100)
            .height(50)
            .backgroundColor(Color.Orange)
        }
      }
      // 触摸时显示 2s后消失
      .scrollBar(BarState.Auto)
      //分割线
      /**
       * param1->分割线宽度
       * param2->分割线颜色
       * param3->距开始位置外边距为10vp
       * param4->距结束位置外边距为10vp
       */
      .divider({strokeWidth:5,color:Color.Orange,startMargin:10,endMargin:10})
      .layoutStyles()
    }
  }
}

@Styles
function layoutStyles() {
  .width('100%')
  .height(200)
  .backgroundColor('#ccc')
}
