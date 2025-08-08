@Entry
@Component
struct Index {
  build() {
    Column() {
      Text('边框线')
        .width(100)
        .height(40)
        .textAlign(TextAlign.Center)
        // 黑色 实线 边框
        .border({width:1})
        // 红色 实线 边框
        // .border({width:1,color:Color.Red})
        // 橙色 点线 边框
        // .border({width:1,color:'red',style:BorderStyle.Dotted})

    }
  }
}

