import { storage, UserInfo } from './LocalStorageTest';

@Entry(storage)
@Component
struct LocalStorage02 {
  @LocalStorageLink('user')
  user: UserInfo = {
    name: 'rose',
    age: 18
  }

  build() {
    Row() {
      Column() {
        Text('我是页面 2：')
          .fontSize(40)
        Text(JSON.stringify(this.user))
          .fontSize(50)
          .fontWeight(FontWeight.Bold)
          .onClick(() => {
            this.user.name = '罗伯特'
            this.user.age = 99
          })
      }
      .width('100%')
    }
    .height('100%')
  }
}