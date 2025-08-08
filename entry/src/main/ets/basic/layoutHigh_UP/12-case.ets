import curves from '@ohos.curves'


@Entry
@Component
struct case_ {
  build() {
    Column() {
      Image($r('app.media.Huge'))
        .width('100%')
        .borderRadius(10)
        .stateStyles({
          /**
           * 参数        描述
           * normal     组件无状态时的样式
           * pressed    组件按下时的样式
           * disabled   组件无禁用时的样式
           * focused    组件获得焦点时的样式
           * clicked    组件点击状态时的样式
           */
          normal: {
            .scale({ x: 1, y: 1 })
          },
          pressed: {
            //设置缩放比例
            .scale({ x: 0.8, y: 0.8 })
          }
        })
        .animation({
          /**
           * 参数          描述
           * duration     设置动画时长。（默认 100 单位 ms）
           * curve        设置动画曲线。（默认 Curve.EaseInOut）
           * delay        设置动画延迟播放时间（默认 0 不延迟播放 单位 ms）
           * iterations   设置动画播放次数 （默认 1 设置 -1 时 无限次播放 设置 0 无动画播放效果）
           */
          duration: 2000,
          // 速度曲线
          curve: curves.springMotion(),
          iterations: -1
        })
      Text('看到游本昌年轻的时候，终于知道他为啥看见胡给俺泛泪光了,他想起了他以前的日子，都是大器晚成')
        .fontSize(20)
        .fontColor(Color.Black)
        .textOverflow({ overflow: TextOverflow.Ellipsis })
        .maxLines(2)
        .margin({top:15,bottom:10,left:5,right:5})
      Row(){
        Image($r('app.media.media'))
          .width(40)
          .offset({x:5})
        Text('  娱小鱼')
          .fontSize(30)
          .fontColor(Color.Black)
          .layoutWeight(1)
        Image($r('app.media.count'))
          .width(70)
          .offset({x:0})
      }
    }
    .padding(10)
    .layoutStyles()
  }
}

@Styles
function layoutStyles() {
  .width('100%')
  .height('85%')
  .backgroundColor('#e8e8e8')
  .borderRadius(10)

}
