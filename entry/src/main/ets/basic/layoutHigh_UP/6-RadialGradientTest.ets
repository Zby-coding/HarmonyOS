@Entry
@Component
struct listDivider {
  build() {
    Column({ space: 10 }) {
      Text('张淇乐')
        .width(100)
        .height(50)
        .backgroundColor(Color.Pink)/**
         * 线性
         *
         * angle:线性渐变的起始角度（选择加入此参数）默认180
         * direction:线性渐变的方向，设置后angle不生效（选择加入此参数）
         * colors:[['color1',color1所处位置],['color2',color2所处位置]]（必须加入此参数）
         * repeating:是否重复着色
         *
         * 径向
         *
         * center:径向渐变的中心点坐标（必填参数）
         * radius:径向渐变的半径（必填参数）
         * colors:[['color1',color1所处位置],['color2',color2所处位置]]（必须加入此参数）
         * repeating:是否重复着色
         */
        .radialGradient({
          center: [40, 0],
          radius: 40,
          //浮点数 百分比 渐变从xx%多少的位置开始加入
          colors: [
            ['rgba(255,255,255,0.6)', 0],
            ['rgba(255,255,255,0)', 1]
          ]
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
