@Entry
@Component
struct Index {
  @State message: string = 'Hello World';

  build() {
    Column({ space: 5 }) {
      Text('Text(\'Harmonyos 是新一代的智能终端操作系统，为不同设备的智能化、互联与协同提供了统一的语带来简洁，流畅，连续，安全可靠的全场景交互体验。\')言。')
        .fontSize(14)
        .textIndent(28)
        .backgroundColor(Color.Orange)
        .textOverflow({ overflow: TextOverflow.Ellipsis })
        .maxLines(2)

      Text('Text(\'Harmonyos 是新一代的智能终端操作系统，为不同设备的智能化、互联与协同提供了统一的语带来简洁，流畅，连续，安全可靠的全场景交互体验。\')言。')
        .fontSize(14)
        .textIndent(28)
        .backgroundColor(Color.Pink)
        .textOverflow({ overflow: TextOverflow.Clip })
        .maxLines(2)
      Text('Text(\'Harmonyos 是新一代的智能终端操作系统，为不同设备的智能化、互联与协同提供了统一的语带来简洁，流畅，连续，安全可靠的全场景交互体验。\')言。')
        .fontSize(14)
        .textIndent(28)
        .backgroundColor(Color.Pink)
        .textOverflow({ overflow: TextOverflow.MARQUEE })

    }

  }
}
