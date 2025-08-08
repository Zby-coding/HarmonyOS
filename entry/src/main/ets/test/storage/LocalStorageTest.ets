import { router } from '@kit.ArkUI'

export class UserInfo {
  name: string = ''
  age: number = 0
}

let userData: Record<string, UserInfo> = {
  'user': {
    name: 'jack',
    age: 18
  }
}

export const storage = new LocalStorage(userData)

@Entry(storage)
@Component
struct Index {
  @LocalStorageProp('user')
  user: UserInfo = {
    name: 'rose',
    age: 18
  }

  build() {
    Column({ space: 15 }) {
      Text('我是首页：')
        .fontSize(40)
      Text('name:' + this.user.name)
        .fontSize(40)
      Text('age:' + this.user.age)
        .fontSize(40)
      Button('去页面 2')
        .onClick(() => {
          router.pushUrl({ url: 'test/storage/LocalStorageTestB' })
        })

      Divider()
      ChildA()
      Divider()
      ChildB()
    }
    .width('100%')
    .height('100%')
    .justifyContent(FlexAlign.Center)
  }
}

@Component
struct ChildA {
  @LocalStorageLink('user')
  user: UserInfo = {
    name: '',
    age: 0
  }

  build() {
    Column() {
      Text('我是子组件A')
        .fontSize(30)
      Text(this.user.name)
        .onClick(() => {
          this.user.name += '!'
        })
    }
    .backgroundColor(Color.Orange)
    .width('100%')

  }
}

@Component
struct ChildB {
  @LocalStorageLink('user')
  user: UserInfo = {
    name: '',
    age: 0
  }

  build() {
    Column() {
      Text('我是子组件B')
        .fontSize(30)
      Text(this.user.age.toString())
        .onClick(() => {
          this.user.age++
        })
    }
    .backgroundColor(Color.Blue)
    .width('100%')

  }
}

