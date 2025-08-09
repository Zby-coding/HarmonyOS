@Entry
@Component
struct AddTask {
  @State message: string = 'Hello World';
  @State isSelected: boolean = false
  @State currentState: boolean = false
  content: string = ''
  selectedDate: Date = new Date()
  getCalendarDate = () => {
    CalendarPickerDialog.show({
      selected: this.selectedDate,
      onChange: (value) => {
        console.log('CalendarPickerDialog -----> ', JSON.stringify(value))
      }
    })
  }
  timePickerChange = () => {
    TimePickerDialog.show({
      selected: this.selectedDate,
      useMilitaryTime: true, //todo 24小时⏲
      onAccept: (value) => {
        console.log('TimePickerDialog -----> ', JSON.stringify(value))
      },
      selectedTextStyle: {
        font: { size: 15, weight: FontWeight.Bold },
      }
    })
  }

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
          Divider().strokeWidth(1).color($r('app.color.text_color')).width('95%')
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
          TextInput({ placeholder: '请输入日期' })
            .onClick(() => {
              this.getCalendarDate()
            })
            .type(InputType.Normal)
            .fontColor($r('app.color.text_color'))
            .fontWeight(FontWeight.Bold)
            .backgroundColor('#EEF0F2')
            .placeholderColor($r('app.color.text_color'))
            .borderRadius(0)
          Divider().strokeWidth(1).color($r('app.color.text_color'))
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
              .onClick(this.timePickerChange)
            Divider().strokeWidth(1).color($r('app.color.text_color'))
              .width('95%')
          }
          .width('45%')

          Column({ space: 10 }) {
            TextInput({ placeholder: '请输入结束日期' })
              .type(InputType.Normal)
              .fontColor($r('app.color.text_color'))
              .fontWeight(FontWeight.Bold)
              .placeholderFont({ weight: FontWeight.Bold })
              .backgroundColor('#EEF0F2')
              .placeholderColor($r('app.color.text_color'))
              .borderRadius(0)
              .onClick(this.timePickerChange)
            Divider().strokeWidth(1).color($r('app.color.text_color'))
              .width('95%')
          }
          .width('45%')
        }
        .width('100%')
      }
      .width('100%')
      .offset({ y: -20 })
      .justifyContent(FlexAlign.Start)
      .alignItems(HorizontalAlign.Start)

      Column() {
        Column({ space: 10 }) {
          Text('描述')
            .fontSize(12)
            .fontColor($r('app.color.add_title_color'))
            .margin({ left: 10 })
          TextInput({ placeholder: '请输入核心内容' })
            .fontColor($r('app.color.text_color'))
            .placeholderFont({ weight: FontWeight.Bold })
            .fontWeight(FontWeight.Bold)
            .backgroundColor('#EEF0F2')
            .placeholderColor($r('app.color.text_color'))
            .borderRadius(0)
          Divider().strokeWidth(1).color($r('app.color.text_color')).width('95%')
        }
        .offset({ y: -20 })
        .justifyContent(FlexAlign.Start)
        .alignItems(HorizontalAlign.Start)
      }

      Column({ space: 10 }) {
        Column() {
          Text('类型')
            .fontSize(12)
            .fontColor($r('app.color.add_title_color'))
            .margin({ left: 20 })
            .width('100%')
        }

        Row({ space: 130 }) {
          Row() {
            Radio({ group: 'type', value: 'self' })
              .onChange((isSelected) => {
                if (isSelected) {
                  this.isSelected = true
                }
              })
              .radioStyle({ checkedBackgroundColor: $r('app.color.text_color') })
            Text('个人任务').fontWeight(700)
          }

          Row() {
            Radio({ group: 'type', value: 'work' })
              .onChange((isSelected) => {
                if (isSelected) {
                  this.isSelected = true
                }
              })
              .radioStyle({ checkedBackgroundColor: $r('app.color.text_color') })
            Text('工作任务').fontWeight(700)

          }
        }.margin({ bottom: 10 })

        Column() {
          Column({ space: 10 }) {
            Text('标签')
              .alignSelf(ItemAlign.Start)
              .fontSize(12)
              .fontColor($r('app.color.add_title_color'))
              .margin({ left: 10, bottom: 10 })
          }
          .width('100%')

          Row() {
            Text('工作')
              .backgroundColor('#ff732cb5')
              .width(80)
              .height(35)
              .textAlign(TextAlign.Center)
              .margin({ right: 5 })
              .border({
                width: 2,
                color: this.currentState ? Color.Pink : Color.Transparent
              })
              .onClick(() => {
                this.currentState = !this.currentState
              })
            Text('生活')
              .backgroundColor('#ffd99011')
              .width(80)
              .height(35)
              .textAlign(TextAlign.Center)
              .margin({ right: 5 })
              .border({
                width: 2,
                color: this.currentState ? Color.Pink : Color.Transparent
              })
              .onClick(() => {
                this.currentState = !this.currentState
              })
            Text('学习')
              .backgroundColor('#ffe95b10')
              .width(80)
              .height(35)
              .textAlign(TextAlign.Center)
              .margin({ right: 5 })
              .border({
                width: 2,
                color: this.currentState ? Color.Pink : Color.Transparent
              })
              .onClick(() => {
                this.currentState = !this.currentState
              })
            Text('娱乐')
              .fontSize('#ff10e7ab')
              .backgroundColor('#ff10e7ab')
              .width(80)
              .height(35)
              .textAlign(TextAlign.Center)
              .margin({ right: 5 })
              .border({
                width: 2,
                color: this.currentState ? Color.Pink : Color.Transparent
              })
              .onClick(() => {
                this.currentState = !this.currentState
              })
          }
          .justifyContent(FlexAlign.SpaceBetween)
        }.margin({ bottom: 20 })

        Button('创建任务').width('80%').alignSelf(ItemAlign.Center)
      }
      .width('100%')
      .offset({ y: -20 })
      .justifyContent(FlexAlign.SpaceEvenly)
      .alignItems(HorizontalAlign.Start)

    }
    .backgroundColor('#EEF0F2')
    .width('100%')
    .height('100%')
    .padding(10)
    .expandSafeArea([SafeAreaType.SYSTEM], [SafeAreaEdge.BOTTOM, SafeAreaEdge.TOP])
  }
}


