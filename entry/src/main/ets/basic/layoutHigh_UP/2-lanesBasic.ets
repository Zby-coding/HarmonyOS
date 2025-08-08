@Entry
@Component
struct listBasic {
  build() {
    Column() {

      List() {
        ListItem() {
          Text('文字')
            .width(100)
            .height(50)
            .backgroundColor(Color.Orange)
        }
        ListItem() {
          Text('文字')
            .width(100)
            .height(50)
            .backgroundColor(Color.Orange)
        }
        ListItem() {
          Text('文字')
            .width(100)
            .height(50)
            .backgroundColor(Color.Orange)
        }

        ListItem() {
          Text('文字')
            .width(100)
            .height(50)
            .backgroundColor(Color.Orange)
        }
        ListItem() {
          Text('文字')
            .width(100)
            .height(50)
            .backgroundColor(Color.Orange)
        }
      }
      // .lanes()
      // parm1->设置交叉轴方向列数
      // parm1->设置交叉轴方向列间距
      .lanes(3,20)
      .layoutStyles()
    }
  }
}

@Styles
function layoutStyles() {
  .width('100%')
  .height(200)
  .backgroundColor('#ccc')
}
