/**
 * 使用状态管理可以构建一个动态的画面，用户与程序交互触发文本状态变更
 * 组件拥有变量，变量必须被装饰器装饰才可变为状态变量，状态变量的改变会引起ui的渲染刷新
 * 不使用状态，ui只能在初始化时渲染，后续将不会刷新
 */


@Entry
@Component
struct case_ {
  // 被状态装饰器装饰的变量成为状态变量
  // 必须设置初始值和类型
  @State costPrice: number = 30
  @State currentPrice: number = 22
  @State count: number = 1

  build() {
    Column() {
      Column({ space: 8 }) {
        Row() {
          // 图片
          Image($r('app.media.ic_product'))
            .width(100)
            .borderRadius(8)
          // 文字
          Column({ space: 10 }) {
            Column({ space: 10 }) {
              Text('冲销量1000ml缤纷八果水果捞')
                .lineHeight(20)
                .fontSize(14)
              Text('含1份折扣商品？')
                .fontColor('#7f7f7f')
                .fontSize(12)
            }
            .width('100%')
            .alignItems(HorizontalAlign.Start)

            Row() {
              // 价格
              Row({ space: 5 }) {
                Text() {
                  Span('￥')
                    .fontSize(14)
                  Span(this.currentPrice.toString())
                    .fontSize(18)
                }
                .fontColor('#ff4000')
                Text(){
                  Span('￥')
                  Span(this.costPrice.toString())
                }
                .fontSize(14)
                .decoration({ type: TextDecorationType.LineThrough, color: '#999' })
              }

              //加减
              Row() {
                Text('-')
                  .width(22)
                  .height(22)
                  .border({ width: 1, color: '#e1e1e1', radius: { topLeft: 5, bottomRight: 5 } })
                  .textAlign(TextAlign.Center)
                  .fontWeight(700)
                //单机数量-1
                  .onClick(()=>{
                    this.count -=1
                  })
                Text(this.count.toString())
                  .height(22)
                  .padding({left:10,right:10})
                  .fontSize(14)
                  .border({width:{top:1,bottom:1},color:'#e1e1e1'})                  .fontSize(14)
                Text('+')
                  .width(22)
                  .height(22)
                  .border({ width: 1, color: '#e1e1e1', radius: { topLeft: 5, bottomRight: 5 } })
                  .textAlign(TextAlign.Center)
                  .fontWeight(700)
                //单机数量+1
                  .onClick(()=>{
                    this.count +=1
                  })
              }
            }
            .width('100%')
            .justifyContent(FlexAlign.SpaceBetween)
          }
          .height(75)
          .layoutWeight(1)
          .justifyContent(FlexAlign.SpaceBetween)
        }
        .width('100%')
        .alignItems(VerticalAlign.Top)
        .padding(20)
        // 结算
        Row({ space: 10 }) {
          //价格
          Column({ space: 5 }){
          Text() {
            Span(`已选${this.count} 件`)
              .fontColor('#848484')
            Span('合计:')
            Span('￥')
              .fontColor('#fd4104')
            Span((this.costPrice*this.count).toString())
              .fontColor('fd1404')
              .fontSize(16)
          }
          .fontSize(14)
          Text(`共减￥${(this.costPrice-this.currentPrice) * this.count}`)
            .fontColor('#fd4104')
            .fontSize(12)
        }
        .alignItems(HorizontalAlign.End)

        // 结算按钮
        Button('结算外卖')
          .width(110)
          .height(40)
          .backgroundColor('#fed70e')
          .backgroundColor('#564200')
          .fontSize(16)
          .fontWeight(600)
      }
      .width('100%')
      .height(70)
      .backgroundColor('#fff')
      .position({ x: 0, y: '100%' })
      .translate({ y: '-100%' })
      .padding({ left: 20, right: 20 })
      .justifyContent(FlexAlign.End)
    }
  }
  .width('100%')
  .height('100%')
    .backgroundColor('#f3f3f3')
}
}