import router from '@ohos.router';

@Entry
@Component
struct Testhook {
  @State message: string = 'Hello World';

  // 页面出现前回调
  aboutToAppear(): void {
    console.log('初始化执行aboutToAppear hook ----->  ')
  }

  aboutToDisappear(): void {
    console.log('页面析构销毁时执行aboutToDisappear -----> ')
  }

  onDidBuild(): void {
    console.log('构建页面，执行onDidBuild -----> ')
  }

  build() {
    RelativeContainer() {
      Text(this.message)
        .id('TesthookHelloWorld')
        .fontSize($r('app.float.page_text_font_size'))
        .fontWeight(FontWeight.Bold)
        .alignRules({
          center: { anchor: '__container__', align: VerticalAlign.Center },
          middle: { anchor: '__container__', align: HorizontalAlign.Center }
        })
        .onClick(() => {
          this.message = 'Welcome';
          console.log('状态变更');
          router.pushUrl({ 'url': 'pages/Index' })
        })

    }
    .height('100%')
    .width('100%')
  }
}