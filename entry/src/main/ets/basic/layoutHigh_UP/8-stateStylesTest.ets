@Entry
@Component
struct stateStylesTest {
  build() {
    Column({ space: 10 }) {
      Text('文字')
        .width(50)
        .height(50)
        .backgroundColor(Color.Orange)
        .stateStyles({
          /**
           * 参数        描述
           * normal     组件无状态时的样式
           * pressed    组件按下时的样式
           * disabled   组件无禁用时的样式
           * focused    组件获得焦点时的样式
           * clicked    组件点击状态时的样式
           */
          clicked: {
            .width(200)
          }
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
