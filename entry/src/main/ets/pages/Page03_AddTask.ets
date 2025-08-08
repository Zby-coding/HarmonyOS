@Entry
@Component
struct Page03_AddTask {
  @State message: string = 'Hello World';

  build() {
    Column({ space: 10 }) {
      Text('新建任务')
        .fontSize(20)
        .offset({ y: -35 })
        .fontWeight(FontWeight.Bold)
        .fontColor($r('app.color.text_color'))
      Column() {
        Column({ space: 10 }) {
          Text('标题')
            .fontSize(12)
            .fontColor($r('app.color.add_title_color'))
            .margin({ left: 10 })
          TextInput({ placeholder: '请输入任务名字' })
            .fontColor($r('app.color.text_color'))
            .placeholderFont({ weight: FontWeight.Bold })
            .fontWeight(FontWeight.Bold)
            .backgroundColor('#EEF0F2')
            .placeholderColor($r('app.color.text_color'))
            .borderRadius(0)
          Divider().strokeWidth(1).color('#ccc').width('95%')
        }
        .offset({ y: -20 })
        .justifyContent(FlexAlign.Start)
        .alignItems(HorizontalAlign.Start)
      }

      Column() {
        Column({ space: 10 }) {
          Text('日期')
            .fontSize(12)
            .fontColor($r('app.color.add_title_color'))
            .margin({ left: 10 })
          TextInput({ placeholder: '请输入日期', text: '2022-05-05' })
            .type(InputType.Normal)
            .fontColor($r('app.color.text_color'))
            .fontWeight(FontWeight.Bold)
            .backgroundColor('#EEF0F2')
            .placeholderColor($r('app.color.text_color'))
            .borderRadius(0)
          Divider().strokeWidth(1).color('#ccc')
            .width('95%')
        }
        .offset({ y: -20 })
        .justifyContent(FlexAlign.Start)
        .alignItems(HorizontalAlign.Start)
      }

      Column({ space: 10 }) {
        Row() {
          Text('时间')
            .fontSize(12)
            .fontColor($r('app.color.add_title_color'))
            .margin({ left: 10 })
        }
        .width('100%')
        .justifyContent(FlexAlign.Start)
        .alignItems(VerticalAlign.Top)

        Row({ space: 20 }) {
          Column({ space: 10 }) {
            TextInput({ placeholder: '请输入开始日期' })
              .type(InputType.Normal)
              .fontColor($r('app.color.text_color'))
              .placeholderFont({ weight: FontWeight.Bold })
              .fontWeight(FontWeight.Bold)
              .backgroundColor('#EEF0F2')
              .placeholderColor($r('app.color.text_color'))
              .borderRadius(0)
            Divider().strokeWidth(1).color('#ccc')
              .width('95%')
          }
          .width('45%')
          .height('30%')

          Column({ space: 10 }) {
            TextInput({ placeholder: '请输入结束日期' })
              .type(InputType.Normal)
              .fontColor($r('app.color.text_color'))
              .fontWeight(FontWeight.Bold)
              .placeholderFont({ weight: FontWeight.Bold })
              .backgroundColor('#EEF0F2')
              .placeholderColor($r('app.color.text_color'))
              .borderRadius(0)
            Divider().strokeWidth(1).color('#ccc')
              .width('95%')
          }
          .width('45%')
          .height('30%')
        }
        .width('100%')
      }
      .width('100%')
      .height('30%')
      .offset({ y: -20 })
      .justifyContent(FlexAlign.Start)
      .alignItems(HorizontalAlign.Start)

    }
    .backgroundColor('#EEF0F2')
    .width('100%')
    .height('100%')
    .padding(10)
    .expandSafeArea([SafeAreaType.SYSTEM], [SafeAreaEdge.BOTTOM, SafeAreaEdge.TOP])
  }
}