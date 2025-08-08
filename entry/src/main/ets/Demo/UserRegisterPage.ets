@Entry
@Component
struct UserRegister {
  addressList: Array<SelectOption> =
    [{ value: '北京' }, { value: '上海' }, { value: '河南' }, { value: '湖南' }, { value: '广州' }]

  build() {
    Column() {
      Text('用户注册')
        .fontColor(Color.Black)
        .fontSize(50)
        .fontWeight(700)
        .margin({ bottom: 10 })
      Divider().width('100%').color(Color.Gray).height(5)
      //性别
      Row({ space: 10 }) {
        Text('性别:')
          .fontSize(20)
        Radio({ value: 'male', group: 'sex' })
        Text('男')
          .fontSize(20)
        Radio({ value: 'female', group: 'sex' })
        Text('女')
          .fontSize(20)
      }
      .width('100%')
      .padding(15)
      .alignSelf(ItemAlign.Start)

      // 地址
      Row({ space: 10 }) {
        Text('地址:').fontSize(20)

        Select(this.addressList)
          .padding(15)
          .alignSelf(ItemAlign.Start)
          .value('请选择地址')
          .alignSelf(ItemAlign.Center)
          .width('80%')
          .height(45)
      }
      .padding(15)
      .alignSelf(ItemAlign.Start)

      //爱好
      Row({ space: 10 }) {
        Text('爱好:').fontSize(20)
        Checkbox({ name: 'pp', group: 'hobby' })
        Text('乒乓球')
        Checkbox({ name: 'ym', group: 'hobby' })
        Text('羽毛球')
        Checkbox({ name: 'lq', group: 'hobby' })
        Text('篮球')
      }
      .padding(15)
      .alignSelf(ItemAlign.Start)

      //生日
      Row({ space: 10 }) {
        Text('生日:').fontSize(20)
        DatePicker({ mode: DatePickerMode.DATE, start: new Date(), end: new Date() })
          .width('50%')
          .height(50)
      }
      .alignSelf(ItemAlign.Start)
      .padding(15)

      // 记住我
      Row({ space: 15 }) {
        Checkbox({ name: 'remember' })
        Text('记住我').fontColor(Color.Blue).fontSize(20)
      }

      //注册
      Row() {
        Button('注册').onClick((event: ClickEvent) => {

        })
          .width('95%')
      }
      .margin({ top: 20 })
    }
    .width('100%')
    .height('100%')
  }
}