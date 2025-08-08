import curves from '@ohos.curves'


@Entry
@Component
struct translateTest {
  build() {
    Column() {
      Image($r('app.media.cat'))
        .width(200)
        .aspectRatio(1)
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
            .translate({ x: 0 })
          },
          pressed:{
            //设置以组件左上角为坐标原点移动
            .translate({x:100})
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
    }
    .padding(20)
  }
}

@Styles
function layoutStyles() {
  .width('100%')
  .height(200)
  .backgroundColor('#fff')

}
