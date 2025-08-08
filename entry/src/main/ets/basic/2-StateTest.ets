// 状态管理
@Entry
@Component
struct Index {
  @State message: string = '张淇乐';

  build() {
    Column(){
      Text(this.message)
        .fontColor(Color.Pink)
        .fontSize(80)
        .fontWeight(700)
        .onClick(()=>{
          this.message = "段宇杰"
        })
    }
    .width('100%')
    .height('100%')
    .justifyContent(FlexAlign.Center)
  }
}

