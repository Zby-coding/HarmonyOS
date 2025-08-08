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


@Entry
@Component
struct TaoBaoPage {
  //数据源
  nums:number[] = Array.from({length:12})
  build() {
    Grid() {
      ForEach(this.nums,(item:number,index:number)=>{
        if (index === 2){
          GridItem(){
            Text(index + '')
            .fontColor(Color.White)
            .fontSize(20)
          }
          .backgroundColor('#9dc3e6')
          // 合并列
          .columnStart(3)
          .columnEnd(4)
        }else if(index === 3){
          GridItem(){
            Text(index + '')
              .fontColor(Color.White)
              .fontSize(20)
          }
          .backgroundColor('#9dc3e6')
          // 合并行
          .rowStart(2)
          .rowEnd(3)
        }else{
          GridItem(){
            Text(index+'')
              .fontColor(Color.White)
              .fontSize(20)
          }
          .backgroundColor('#9dc3e6')
        }
      })
    }
    .columnsTemplate('1fr 1fr 1fr 1fr')
    .rowsTemplate('1fr 1fr 1fr')
    .width('100%')
    .height('100%')
    .rowsGap(10)
    .columnsGap(10)
    .padding(10)
  }
}