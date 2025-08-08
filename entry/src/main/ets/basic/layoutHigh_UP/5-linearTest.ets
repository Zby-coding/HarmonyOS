@Entry
@Component
struct listDivider {
  build() {
    Column({space:10}) {
      Text('张淇乐')
        .width(100)
        .height(50)
        .backgroundColor(Color.Pink)
        /**
         * angle:线性渐变的起始角度（选择加入此参数）默认180
         * direction:线性渐变的方向，设置后angle不生效（选择加入此参数）
         * colors:[['color1',color1所处位置],['color2',color2所处位置]]（必须加入此参数）
         * repeating:是否重复着色
         */
        .linearGradient({
          direction:GradientDirection.Right,
          //浮点数 百分比 渐变从xx%多少的位置开始加入
          colors:[['red',0.1],['#fc0',0.8]]
        })
    }
    .padding(20)
  }
}

@Styles
function layoutStyles() {
  .width('100%')
  .height(200)
  .backgroundColor('#ccc')
}
