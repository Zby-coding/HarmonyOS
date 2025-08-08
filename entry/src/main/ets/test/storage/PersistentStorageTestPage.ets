PersistentStorage.persistProp<string>('info', '你今天学习了吗？')

@Entry
@Component
struct PersistentStorageTestPage {
  @StorageLink('info') info: string = ''

  build() {
    Column() {
      Text(this.info)
        .fontWeight(700)
        .fontSize(30)
        .fontColor(Color.Brown)
        .onClick(() => {
          this.info += '!'
          console.log(' -----> ', 'lll')
        })
    }
    .width('100%')
    .height('100%')
    .justifyContent(FlexAlign.Center)
    .alignItems(HorizontalAlign.Center)
  }
}