import { Font } from '@ohos.arkui.UIContext'

@Entry
@Component
struct RegisterPage {
  build() {
    Column() {
      Column({ space: 3 }) {
        Image($r('app.media.ic_logo'))
          .width(60)
          .height(50)
          .margin(5)
        Text('欢迎登录')
          .margin(5)
          .fontWeight(FontWeight.Bold)
          .fontSize(30)
        Text('专注在线考试服务')
          .fontSize(18)
          .margin({ bottom: 60, top: 5 })
          .fontColor('#C7CACE')
          .letterSpacing(0.1)
        Column({ space: 15 }) {
          Row() {
            Image($r('app.media.ic_phone'))
              .width(20)
              .height(20)
              .offset({ x: 30 })
              .zIndex(1)
            TextInput({ placeholder: '请输入手机号码' })
              .padding({ left: 50 })
              .type(InputType.PhoneNumber)
              .margin({ right: 40 })
              .placeholderColor('#ccc')
              .backgroundColor('#fff')
              .border({ style: BorderStyle.Solid, color: '#ccc', width: 1 })
              .borderRadius(5)
          }

          Stack() {
            // 输入框
            TextInput({ placeholder: '请输入密码' })
              .type(InputType.Number)
              .placeholderColor('#ccc')
              .backgroundColor('#fff')
              .border({ style: BorderStyle.Solid, color: '#ccc', width: 1 })
              .borderRadius(5)
              .margin({ right: 40, left: 20 })
              .width(180)
              .height(42)
              .padding({ left: 50 }) // 右侧留出按钮空间

            // 左侧图标
            Image($r('app.media.ic_dun'))
              .width(20)
              .height(20)
              .position({ x: 30, y: 10 }) // 绝对定位

            // 右侧获取验证码按钮
            Text('获取验证码')
              .fontColor(Color.Red)
              .fontWeight(FontWeight.Bold)
              .fontSize(14)
              .padding({
                left: 8,
                right: 8,
                top: 4,
                bottom: 4
              })
              .position({ x: '100%' })  // 右侧定位
              .translate({ x: -110 }) // 向左偏移
              .border({ width: 1, color: Color.Red })
              .borderRadius(5)
              .width(90)
              .height(40)
          }
          .width('100%')
          .height(40)
          .alignContent(Alignment.Start)

          Row() {
            Image($r('app.media.ic_lock'))
              .width(20)
              .height(20)
              .offset({ x: 30 })
              .zIndex(1)
            TextInput({ placeholder: '请设置登录密码' })
              .padding({ left: 50 })
              .type(InputType.PhoneNumber)
              .margin({ right: 40 })
              .placeholderColor('#ccc')
              .backgroundColor('#fff')
              .border({ style: BorderStyle.Solid, color: '#ccc', width: 1 })
              .borderRadius(5)
          }
        }

        Row() {
          Text() {
            Span('同意')
            Span('用户协议')
              .fontColor(Color.Red)
          }
          .offset({ x: -50 })
          Text('忘记密码?')
            .offset({ x: 70 })
            .fontColor(Color.Red)
        }
        .margin(30)

        Button('登录')
          .backgroundColor('#FF0000')
          .width('90%')
          .height(50)
          .borderRadius(5)
          .margin({ bottom: 35 })
        Row() {
          Divider()
            .layoutWeight(1)  // 自动占据剩余空间
            .height(1)
            .backgroundColor('#ccc') // 使用backgroundColor代替color
          Text('其他登录方式')
            .fontSize(18)
            .fontColor('#C7CACE')
            .margin({ left: 15, right: 15 })  // 添加左右间距
            //.textAlign(TextAlign.Center)
            .letterSpacing(0.1)
          Divider()
            .layoutWeight(1)  // 自动占据剩余空间
            .height(1)
            .backgroundColor('#ccc') // 使用backgroundColor代替color
        }
        .width('100%')
        .alignItems(VerticalAlign.Center)
        .padding({ left: 20, right: 20 }) // 整体左右边距
        Image($r('app.media.ic_wechat'))
          .width(70)
          .height(70)
          .align(Alignment.Center)
          .margin(20)
        Row() {
          Text('还没有账号?')
            .fontSize(18)
            .fontColor('#ccc')
            .margin({ right: 10 })
          Text('立即注册')
            .fontSize(18)
            .fontColor(Color.Red)
            .margin({ right: 10 })
        }
      }
    }
    .width('100%')
    .height('100%')
  }
}