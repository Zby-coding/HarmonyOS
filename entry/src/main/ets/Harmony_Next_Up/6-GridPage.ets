/**
 * grid 网格布局组件
 *    子组件必须为gridItem
 *    支持行列数自定义宽高、支持合并
 *    行和列分割的单元格所组成
 *    若设置宽高，则为自定义的值，如果没有设置宽高，则以父组件的宽高做自适应
 *
 *    设置行列数占比
 *       属性(单位:fr 行列数占比)
 *       rowTemplate 控制行数和尺寸占比
 *       columnTemplate 控制列数和尺寸占比
 *
 *    eg:计算器、wx小程序
 *
 *
 */
import font from '@ohos.font';

@Entry
@Component
struct SwipeCase {
  @State msg: string = '张淇乐';

  build() {
    Grid() {
      GridItem() {
        Text('C')
          .fontColor(Color.Black)
          .backgroundColor(Color.White)
          .fontWeight(FontWeight.Bold)
      }
      .backgroundColor('#F4F5F7')
      .borderRadius(10)

      GridItem() {
        Row(){
          Stack(){
            Image($r('app.media.ic_del'))
              .width(20)
              .height(20)
              .zIndex(1)
              .align(Alignment.Center)
            Text()
              .width(0)
              .height(50)}
        }
      }
      .backgroundColor('#F4F5F7')
      .borderRadius(10)

      GridItem() {
        Text('%')
          .fontColor(Color.Black)
          .backgroundColor(Color.White)
      }
      .backgroundColor('#F4F5F7')
      .borderRadius(10)
      GridItem() {
        Text('÷')
          .fontColor(Color.White)
      }
      .backgroundColor('#3C82F4')
      .borderRadius(10)
      GridItem() {
        Text('7')
          .fontColor(Color.Black)
          .backgroundColor(Color.White)
      }
      .backgroundColor('#fff')
      .borderRadius(10)

      GridItem() {
        Text('8')
          .fontColor(Color.Black)
          .backgroundColor(Color.White)
      }
      .backgroundColor('#fff')
      .borderRadius(10)
      GridItem() {
        Text('9')
          .fontColor(Color.Black)
          .backgroundColor(Color.White)
      }
      .backgroundColor('#fff')
      .borderRadius(10)
      GridItem() {
        Text('×')
          .fontColor(Color.White)
      }
      .backgroundColor('#3C82F4')
      .borderRadius(10)
      GridItem() {
        Text('4')
          .fontColor(Color.Black)
          .backgroundColor(Color.White)
      }

      GridItem() {
        Text('5')
          .fontColor(Color.Black)
          .backgroundColor(Color.White)
      }

      GridItem() {
        Text('6')
          .fontColor(Color.Black)
          .backgroundColor(Color.White)
      }
      GridItem() {
        Text('-')
          .fontColor(Color.White)
      }
      .backgroundColor('#3C82F4')
      .borderRadius(10)

      GridItem() {
        Text('1')
          .fontColor(Color.Black)
          .backgroundColor(Color.White)
      }

      GridItem() {
        Text('2')
          .fontColor(Color.Black)
          .backgroundColor(Color.White)
      }

      GridItem() {
        Text('3')
          .fontColor(Color.Black)
          .backgroundColor(Color.White)
      }

      GridItem() {
        Text('+')
          .fontColor(Color.White)
      }
      .backgroundColor('#3C82F4')
      .borderRadius(10)
      GridItem() {
        Text('0')
          .fontColor(Color.Black)
          .backgroundColor(Color.White)
      }
      .backgroundColor('#fff')
      .borderRadius(10)
      .columnStart(1)
      .columnEnd(2)
      GridItem() {
        Text('.')
          .fontColor(Color.Black)
          .backgroundColor(Color.White)
          .fontWeight(FontWeight.Bolder)
      }
      .backgroundColor('#fff')
      .borderRadius(10)
      GridItem() {
        Text('=')
          .fontColor(Color.White)
      }
      .backgroundColor('#F2A00C')
      .borderRadius(10)
    }
    .rowsTemplate('1fr 1fr 1fr 1fr 1fr')
    .columnsTemplate('1fr 1fr 1fr 1fr')
    .rowsGap(10)
    .columnsGap(10)
    .width('100%')
    .height(300)
    .padding({ left: 10, right: 10 })    // 确保padding不影响
  }
}