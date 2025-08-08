import { Font } from '@ohos.arkui.UIContext'

@Entry
@Component
struct resetPasswordPage {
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
        Column({space:15}) {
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
            TextInput({ placeholder: '请输入验证码' })
              .type(InputType.Number)
              .placeholderColor('#ccc')
              .backgroundColor('#fff')
              .border({ style: BorderStyle.Solid, color: '#ccc', width: 1 })
              .borderRadius(5)
              .margin({ right: 40, left: 20 })
              .width(320)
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
              .borderRadius(5)
              .position({ x: '100%', y: 8 })  // 右侧定位
              .translate({ x: -110 }) // 向左偏移
              .border({width:1,color:Color.Red})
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
            TextInput({ placeholder: '请设置新密码' })
              .padding({ left: 50 })
              .type(InputType.PhoneNumber)
              .margin({ right: 40 })
              .placeholderColor('#ccc')
              .backgroundColor('#fff')
              .border({ style: BorderStyle.Solid, color: '#ccc', width: 1 })
              .borderRadius(5)
          }
          Row() {
            Image($r('app.media.ic_lock'))
              .width(20)
              .height(20)
              .offset({ x: 30 })
              .zIndex(1)
            TextInput({ placeholder: '请再次输入新密码' })
              .padding({ left: 50 })
              .type(InputType.PhoneNumber)
              .margin({ right: 40 })
              .placeholderColor('#ccc')
              .backgroundColor('#fff')
              .border({ style: BorderStyle.Solid, color: '#ccc', width: 1 })
              .borderRadius(5)
          }
          Row(){
            Text('确认修改')
              .backgroundColor(Color.Red)
              .width('90%')
              .borderRadius(5)
              .fontColor(Color.White)
              .padding({bottom:10,top:10})
              .textAlign(TextAlign.Center)
          }
          Text('返回登陆')
            .fontColor(Color.Red)
            .textAlign(TextAlign.Center)
            .fontSize(12)
            .fontWeight(FontWeight.Bold)
            .fontColor('#FF0000')
            .margin(5)
        }
      }
    }
    .width('100%')
    .height('100%')
  }
}