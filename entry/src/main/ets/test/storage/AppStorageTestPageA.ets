class User {
  name: string = ''
  age: number = 0
}

// 第一次初始化时调用此api
AppStorage.setOrCreate<User>('user', { name: 'jack', age: 18 })

/**
 * 支持简单数据类型和复杂数据类型
 * 必须指定唯一的key值，去与持久化存储或别的业务做数据共享
 */
@Entry
@Component
struct AppStorageUse01 {
  @StorageLink('user')
  user: User = {
    name: '',
    age: 0
  }

  build() {
    Column({ space: 15 }) {
      Text('我是父组件：')
        .fontSize(30)
      Text('name:' + this.user.name)
        .fontSize(30)
        .onClick(() => {
          this.user.name += '!'
        })
      Text('age:' + this.user.age)
        .fontSize(30)
        .onClick(() => {
          this.user.age++
        })


      Divider()
      ChildA()
    }
    .width('100%')
    .height('100%')
    .justifyContent(FlexAlign.Center)
  }
}

@Component
struct ChildA {
  @StorageProp('user')
  user: User = {
    name: '',
    age: 0
  }

  build() {
    Column({ space: 15 }) {
      Text('子组件 A：')
        .fontColor(Color.White)
      Text('name:' + this.user.name)
        .fontColor(Color.White)
        .onClick(() => {
          this.user.name += '!'
        })

      Text('age:' + this.user.age)
        .fontColor(Color.White)
        .onClick(() => {
          this.user.age++
        })
    }
    .width('100%')
    .padding(10)
    .backgroundColor(Color.Orange)
  }
}