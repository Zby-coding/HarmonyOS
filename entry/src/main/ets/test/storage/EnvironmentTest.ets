Environment.envProp("accessibilityEnabled", 'aaa')
Environment.envProp("colorMode", 'ccc')
Environment.envProp("fontScale", 'ddd')
Environment.envProp("languageCode", 'ggg')

@Entry
@Component
struct EnvironmentTest {
  @State message: string = 'Hello World';

  aboutToAppear(): void {
    console.log('accessibilityEnabled -----> ', AppStorage.get("accessibilityEnabled"))
    console.log('colorMode -----> ', AppStorage.get("colorMode"))
    console.log('fontScale -----> ', AppStorage.get('fontScale'))
    console.log('languageCode -----> ', AppStorage.get('languageCode'))
  }

  build() {
    Column() {
      Text(this.message)
        .onClick(() => {
          this.message = '你今天学习了吗？'
        })
    }
    .height('100%')
    .width('100%')
    .alignItems(HorizontalAlign.Center)
    .justifyContent(FlexAlign.Center)
  }
}