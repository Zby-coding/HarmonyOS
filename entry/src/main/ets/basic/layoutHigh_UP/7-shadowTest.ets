@Entry
@Component
struct shadowTest {
  build() {
    Column({ space: 10 }) {
      Row(){}
      .layoutStyles()
      .shadow({
        //模糊半径
        radius:20,
        //阴影类型
        type:ShadowType.COLOR,
        //阴影颜色(第四个位置的参数为透明度)
        color:'rgba(0,0,0,1)',
        //X轴偏移
        offsetX:5,
        //Y轴偏移
        offsetY:5,
        //是否内部填充 默认布尔值 为 false
        fill:false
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
