@Entry
@Component
struct Index {
  @State message: string = 'Hello World';
  @State currentTabIndex: number = 0; // 当前选中的tab索引

  build() {
    Column() {
      // 顶部固定区域
      Row() {
        Text('logo')
          .font({ style: FontStyle.Italic })
          .fontFamily('Arial')
          .fontSize(20)
          .fontColor(Color.White)
          .fontWeight(FontWeight.Bold)
          .align(Alignment.Center)
          .padding(15)
        Image($r('app.media.ic_ring'))
          .width(20)
          .align(Alignment.TopEnd)
          .position({ x: 320, y: 20 })
          .fillColor(Color.White)
          .zIndex(1)
      }
      .width('100%')
      .height(60)
      .backgroundColor('#FF0000')

      // 图片
      Image($r('app.media.ic_office'))
        .width('90%')
        .height(150)
        .margin(15)
        .borderRadius(10)

      // 网格菜单
      Row() {
        Grid() {
          GridItem() {
            Image($r('app.media.ic_test'))
              .width(60)
              .borderRadius(10)
              .backgroundColor('#F8FAFC')
              .margin({ left: 10, right: 10 })
          }

          GridItem() {
            Image($r('app.media.ic_train'))
              .width(60)
              .borderRadius(10)
              .backgroundColor('#F8FAFC')
              .margin({ left: 10, right: 10 })
          }

          GridItem() {
            Image($r('app.media.ic_cert'))
              .width(60)
              .borderRadius(10)
              .backgroundColor('#F8FAFC')
              .margin({ left: 10, right: 10 })
          }

          GridItem() {
            Image($r('app.media.ic_cal'))
              .width(60)
              .borderRadius(10)
              .backgroundColor('#F8FAFC')
              .margin({ left: 10, right: 10 })
          }
        }
        .height(80)
        .margin({ bottom: 5, top: 5 })
      }

      // 导航栏
      Row() {
        Text('在线考试')
          .layoutWeight(1)
          .textAlign(TextAlign.Center)
        Text('培训资料')
          .layoutWeight(1)
          .textAlign(TextAlign.Center)
        Text('证书查询')
          .layoutWeight(1)
          .textAlign(TextAlign.Center)
        Text('考试日历')
          .layoutWeight(1)
          .textAlign(TextAlign.Center)
      }
      .width('100%')
      .height(40)
      .padding({ left: 10, right: 10 })
      .backgroundColor('#F8FAFC')
      .margin(-10)

      // 可滚动的List区域
      List({ space: 15 }) {
        ListItem() {
          Column() {
            // 公告栏
            Stack() {
              Text('信用管理师考试相关政策调整，请考生留意最新通知')
                .backgroundColor('#FBE9E9')
                .fontColor(Color.Red)
                .lineHeight(20)
                .borderRadius(15)
                .width('100%')
                .height(65)
                .textAlign(TextAlign.Start)
                .padding({ left: 40, right: 10 })

              Image($r('app.media.ic_laba'))
                .width(15)
                .height(15)
                .fillColor(Color.Red)
                .position({ x: 15, y: 25 })
            }
            .width('100%')
            .height(65)
            .margin({ bottom: 20 })

            // 最新考试标题
            Text('最新考试')
              .fontWeight(FontWeight.Bold)
              .width('100%')
              .margin({ bottom: 15, left: 15 })

            // 考试项目列表
            Column({ space: 15 }) {
              // 第一个考试项目
              Row() {
                Column() {
                  Text('信用管理师中级考试')
                    .fontWeight(FontWeight.Bold)
                    .margin({ bottom: 8 })
                  Text('报名截止：2024年3月20日')
                    .fontColor('#999999')
                    .fontSize(14)
                }
                .alignItems(HorizontalAlign.Start)
                .layoutWeight(1)

                Text('报名')
                  .fontColor(Color.White)
                  .fontSize(16)
                  .padding({ left: 20, right: 20, top: 8, bottom: 8 })
                  .backgroundColor('#DC2626')
                  .borderRadius(5)
              }
              .width('100%')
              .padding(15)
              .backgroundColor('#F9FAFB')
              .borderRadius(15)
              .alignItems(VerticalAlign.Center)

              // 第二个考试项目
              Row() {
                Column() {
                  Text('企业信用评估师认证')
                    .fontWeight(FontWeight.Bold)
                    .margin({ bottom: 8 })
                  Text('报名截止：2024年3月20日')
                    .fontColor('#999999')
                    .fontSize(14)
                }
                .alignItems(HorizontalAlign.Start)
                .layoutWeight(1)

                Text('报名')
                  .fontColor(Color.White)
                  .fontSize(16)
                  .padding({ left: 20, right: 20, top: 8, bottom: 8 })
                  .backgroundColor('#DC2626')
                  .borderRadius(5)
              }
              .width('100%')
              .padding(15)
              .backgroundColor('#F9FAFB')
              .borderRadius(15)
              .alignItems(VerticalAlign.Center)
            }
          }
          .width('100%')
          .padding(20)
          .backgroundColor('#FFFFFF')
          .borderRadius(10)
          .border({
            width: 0.7,
            color: '#E0E0E0',
            radius: 10,
          })
          .margin({ top: 10, bottom: 10 })
        }

        ListItem() {
          Column() {
            // 考试动态标题
            Text('考试动态')
              .fontWeight(FontWeight.Bold)
              .width('100%')
              .margin({ bottom: 15, left: 15 })

            // 考试项目列表
            Column({ space: 15 }) {
              // 第一个考试动态
              Row() {
                Column() {
                  Text('关于2024年度第一批信用管理师考试通知')
                    .fontWeight(FontWeight.Bold)
                    .margin({ bottom: 8 })
                    .fontSize(15)
                  Text('发布时间:2024年2月1日')
                    .margin({ top: 5 })
                    .fontColor('#999999')
                    .fontSize(14)
                }
                .alignItems(HorizontalAlign.Start)
                .layoutWeight(1)
              }
              .width('100%')
              .padding(10)
              .borderRadius(15)
              .alignItems(VerticalAlign.Center)

              // 分割线
              Divider()
                .width('90%')
                .height(1)
                .color('#E5E5E5')
                .margin({ top: 3, bottom: 3 })

              // 第二个考试动态
              Row() {
                Column() {
                  Text('2023年度信用评估师考试成绩公布')
                    .fontWeight(FontWeight.Bold)
                    .margin({ bottom: 8 })
                    .fontSize(15)
                  Text('发布时间:2024年1月25日')
                    .fontColor('#999999')
                    .fontSize(13)
                    .margin({ top: 5 })
                }
                .alignItems(HorizontalAlign.Start)
              }
              .width('100%')
              .padding(10)
              .borderRadius(15)
              .alignItems(VerticalAlign.Center)

              // 分割线
              Divider()
                .width('90%')
                .height(1)
                .color('#E5E5E5')
                .margin({ top: 3, bottom: 3 })

              // 第三个考试动态
              Row() {
                Column() {
                  Text('信用管理师考试大纲更新说明')
                    .fontWeight(FontWeight.Bold)
                    .margin({ bottom: 8 })
                    .fontSize(15)
                  Text('发布时间:2024年1月25日')
                    .fontColor('#999999')
                    .fontSize(13)
                    .margin({ top: 5 })
                }
                .alignItems(HorizontalAlign.Start)
                .layoutWeight(1)
              }
              .width('100%')
              .padding(10)
              .borderRadius(15)
              .alignItems(VerticalAlign.Center)
            }
          }
          .width('100%')
          .padding(20)
          .backgroundColor('#FFFFFF')
          .borderRadius(10)
          .border({
            width: 0.7,
            color: '#E0E0E0',
            radius: 10,
          })
          .margin({ top: 10, bottom: 10 })
        }
      }
      .width('100%')
      .layoutWeight(1)  // List占据剩余空间
      .backgroundColor('#F8FAFC')
      .padding({ top: 10, bottom: 10 })
      .listDirection(Axis.Vertical)
      .edgeEffect(EdgeEffect.Spring)
      .scrollBar(BarState.Auto)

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
      .backgroundColor('#FFFFFF')
      .border({
        width: { top: 1, bottom: 0, left: 0, right: 0 },
        color: '#E0E0E0'
      })
      .padding({ top: 10, bottom: 10 })
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F5F5F5')
    .expandSafeArea([SafeAreaType.SYSTEM], [SafeAreaEdge.TOP])
  }
}