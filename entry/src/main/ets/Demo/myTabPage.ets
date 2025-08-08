@Entry
@Component
struct myTabPage {
  @State currentTabIndex: number = 0; // 当前选中的tab索引

  build() {
    Column() {
      Column() {
        Column() {
          Row() {
            Image($r('app.media.ic_avatar'))
              .width(75)
              .height(75)
              .margin(15)
            Text('王小明')
              .fontSize(20)
              .layoutWeight(1)
              .fontWeight(FontWeight.Bold)
            Image($r('app.media.ic_update'))
              .width(30)
              .margin(15)
          }
          .width('100%')
          .height(100)
          .margin({ bottom: 20 })
          .backgroundColor('#fff')

          Column() {
            Row() {
              Image($r('app.media.ic_record'))
                .width(50)
                .height(50)
                .margin({ left: 5, right: 10, bottom: 10 })
              Text('缴费记录')
                .layoutWeight(1)
              Image($r('app.media.ic_arrow'))
                .width(30)
                .height(30)
                .margin(10)
            }
            .backgroundColor('#fff')
            .width('100%')
            .height(45)

            Divider()
              .height(2)        // 增加高度，更容易看到
              .color('#999999') // 使用更深的颜色
            Row() {
              Image($r('app.media.ic_star'))
                .width(45)
                .height(45)
                .margin({ left: 10, right: 10 })
              Text('我的收藏')
                .layoutWeight(1)
              Image($r('app.media.ic_arrow'))
                .width(30)
                .height(30)
                .margin(10)
            }
            .backgroundColor('#fff')
            .width('100%')
            .height(45)

            Divider()
              .height(2)        // 增加高度，更容易看到
              .color('#999999') // 使用更深的颜色
            Row() {
              Image($r('app.media.ic_loc'))
                .width(35)
                .height(35)
                .margin({ left: 17, right: 10 })
              Text('收货地址')
                .layoutWeight(1)
              Image($r('app.media.ic_arrow'))
                .width(30)
                .height(30)
                .margin(10)
            }
            .backgroundColor('#fff')
            .width('100%')
            .height(45)

            Divider()
              .height(2)        // 增加高度，更容易看到
              .color('#999999') // 使用更深的颜色
            Row() {
              Image($r('app.media.ic_red_ring'))
                .width(35)
                .height(35)
                .margin({ left: 17, right: 10, bottom: 5 })
              Text('消息中心')
                .layoutWeight(1)
              Image($r('app.media.ic_arrow'))
                .width(30)
                .height(30)
                .margin(10)
            }
            .backgroundColor('#fff')
            .width('100%')
            .height(45)

            Divider()
              .height(2)        // 增加高度，更容易看到
              .color('#999999') // 使用更深的颜色
            Row() {
              Image($r('app.media.ic_feedback'))
                .width(30)
                .height(30)
                .margin({ left: 20, right: 10, bottom: 5 })
              Text('意见反馈')
                .layoutWeight(1)
              Image($r('app.media.ic_arrow'))
                .width(30)
                .height(30)
                .margin(10)
            }
            .backgroundColor('#fff')
            .width('100%')
            .height(45)

            Divider()
              .height(2)        // 增加高度，更容易看到
              .color('#999999') // 使用更深的颜色
            Row() {
              Image($r('app.media.ic_update_'))
                .width(35)
                .height(35)
                .margin({ left: 17, right: 10, bottom: 5 })
              Text('检查更新')
                .layoutWeight(1)
              Image($r('app.media.ic_arrow'))
                .width(30)
                .height(30)
                .margin(10)
            }
            .backgroundColor('#fff')
            .width('100%')
            .height(45)

            Divider()
              .height(2)        // 增加高度，更容易看到
              .color('#999999') // 使用更深的颜色
            Row() {
              Image($r('app.media.ic_set'))
                .width(35)
                .height(35)
                .margin({ left: 17, right: 10, bottom: 5 })
              Text('设置')
                .layoutWeight(1)
              Image($r('app.media.ic_arrow'))
                .width(30)
                .height(30)
                .margin(10)
            }
            .backgroundColor('#fff')
            .width('100%')
            .height(45)
            .margin({ bottom: 1, top: 1 })

            Divider()
              .height(2)        // 增加高度，更容易看到
              .color('#999999') // 使用更深的颜色
          }
        }

        // 底部菜单栏
        Row() {
          // 首页
          Column() {
            Image($r('app.media.ic_home'))
              .width(24)
              .height(24)
              .fillColor(this.currentTabIndex === 0 ? '#FF0000' : '#999999')
            Text('首页')
              .fontSize(12)
              .fontColor(this.currentTabIndex === 0 ? '#FF0000' : '#999999')
              .margin({ top: 4 })
          }
          .layoutWeight(1)
          .alignItems(HorizontalAlign.Center)
          .onClick(() => {
            this.currentTabIndex = 0;
          })

          // 课程
          Column() {
            Image($r('app.media.ic_lesson'))
              .width(24)
              .height(24)
              .fillColor(this.currentTabIndex === 1 ? '#FF0000' : '#999999')
            Text('课程')
              .fontSize(12)
              .fontColor(this.currentTabIndex === 1 ? '#FF0000' : '#999999')
              .margin({ top: 4 })
          }
          .layoutWeight(1)
          .alignItems(HorizontalAlign.Center)
          .onClick(() => {
            this.currentTabIndex = 1;
          })

          // 报名
          Column() {
            Image($r('app.media.ic_baoming'))
              .width(24)
              .height(24)
              .fillColor(this.currentTabIndex === 2 ? '#FF0000' : '#999999')
            Text('报名')
              .fontSize(12)
              .fontColor(this.currentTabIndex === 2 ? '#FF0000' : '#999999')
              .margin({ top: 4 })
          }
          .layoutWeight(1)
          .alignItems(HorizontalAlign.Center)
          .onClick(() => {
            this.currentTabIndex = 2;
          })

          // 我的
          Column() {
            Image($r('app.media.ic_user'))
              .width(24)
              .height(24)
              .fillColor(this.currentTabIndex === 4 ? '#FF0000' : '#999999')
            Text('我的')
              .fontSize(12)
              .fontColor(this.currentTabIndex === 4 ? '#FF0000' : '#999999')
              .margin({ top: 4 })
          }
          .layoutWeight(1)
          .alignItems(HorizontalAlign.Center)
          .onClick(() => {
            this.currentTabIndex = 4;
          })
        }
        .width('100%')
        .height(40)
        .backgroundColor('#fff')
        .border({
          width: {
            top: 1,
            bottom: 0,
            left: 0,
            right: 0
          },
          color: '#E0E0E0'
        })
        .offset({ y: 230 })
        .padding({ top: 10, bottom: 10 })
      }
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F7FAFC')
  }
}