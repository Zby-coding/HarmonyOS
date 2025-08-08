@Entry
@Component
struct StackAlignContentZIndexTest {
  build() {
    Column() {
      Stack({ alignContent: Alignment.Bottom }) {
        Image($r('app.media.phonix'))
          .width('100%')
        Image($r('app.media.tiao'))
          .width('100%')
          .offset({ x: -1, y: -5 })
          .zIndex(1)
          .padding(12)
      }

      Column() {
        Text('【凤凰传奇新歌】欢迎来到国风统治区:唢呐一响神曲《铁衣》完美登场！！！')
          .textOverflow({ overflow: TextOverflow.Ellipsis })
          .maxLines(2)
          .fontSize(20)
          .margin({bottom:20,left:10,top:10,right:10})
          .fontWeight(500)
        Row() {
          Image($r('app.media.zan'))
            .width('25%')
            .position({x:1,y:75})
        }
      }
    }
  }
}

@Styles
function layoutStyles() {
  .width('100%')
  .height(150)
  .backgroundColor('#ccc')
}