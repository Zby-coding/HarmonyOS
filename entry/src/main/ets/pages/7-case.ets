@Entry
@Component
struct Index {
  @State message: string = 'Hello World';

  build() {
    Column() {
      Image($r('app.media.store'))
        .width(120)
      Text('帝师县令')
        .lineHeight(60)
        .fontSize(30)
        .fontColor('#1d1c21')
      Text('202万字')
        .lineHeight(24)
        .fontSize(14)
        .fontColor('#999')

      Text('兵荒马乱的世道，赵康一朝穿越成乾国九品县令。' +
        '胸无大志的他并不想争霸天下，只想当个混吃等死，为非作歹' +
        '的土皇帝。于是，在元江县出现了许多奇奇怪怪的东西，老八洗浴城、' +
        '二狗麻将馆、张三养生店.直到有一天女帝微服私访 元江')
        .fontSize(18)
        .textIndent(36)
        .textOverflow({overflow:TextOverflow.Ellipsis})
        .maxLines(4)
        .fontColor('#777')
        .lineHeight(30)
    }
  }
}
