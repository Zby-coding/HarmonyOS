import { ClockUtil } from './ClockUtil';

@Entry
@Component
struct WWQYCase {
  @State day: number = 0
  @State selectedIndex: number = 0
  @StorageProp('bottomRectHeight')
  bottomRectHeight: number = 0;
  @StorageProp('topRectHeight')
  topRectHeight: number = 0;
  @State isShow: boolean = false;

  @Builder
  tabBarBuilder(text: string, imgUrl: ResourceStr, index: number) {
    Column() {
      Row({ space: 5 }) {
        if (imgUrl) {
          Image(imgUrl)
            .width(20)
            .height(20)
            .fillColor(this.selectedIndex === index ? '#1890ff' : '#666')
        }

        Text(text)
          .fontSize(14)
          .fontColor(this.selectedIndex === index ? '#1890ff' : '#666')
          .fontWeight(this.selectedIndex === index ? FontWeight.Bold : FontWeight.Normal)
      }
      .height(49)
      .justifyContent(FlexAlign.Center)
      .width('100%')

      // 底部分割线
      Divider()
        .strokeWidth(1)
        .color('#E5E5E5')
        .width('100%')
    }
    .height(50)
  }

  @Builder
  myBuilder() {
    Column() {
      Text('我是半模态转场')
        .fontSize(40)
        .fontWeight(FontWeight.Bold)
        .fontColor(Color.Pink)
        .textAlign(TextAlign.Center)
        .width(80)
        .borderRadius(10)
    }
    .width('90%')

  }

  build() {
    Stack({ alignContent: Alignment.Bottom }) {
      // 主内容区域
      Column() {
        // 顶部黑色区域
        Column() {
          Row() {
            Image($r('app.media.ic_wa_left_icon'))
              .width(30)
              .height(30)

            Text('今天首胜')
              .fontSize(15)
              .fontColor(Color.White)
              .margin({ right: 5 })
            Text('未完成')
              .fontSize(12)
              .fontColor('#2C3640')
              .fontWeight(FontWeight.Bold)
            Blank()
            Row() {
              Text('已连续打卡')
                .fontColor(Color.White)
              Stack() {
                Image($r('app.media.ic_calendar'))
                  .width(40)
                  .height(40)
                Text(`${this.day}`)
                  .margin({ top: 7 })
                  .fontSize(20)
                  .fontColor(Color.White)
              }

              Text('天')
                .fontColor(Color.White)
            }

            Image($r('app.media.ic_xia_arrow'))
              .width(25)
              .height(25)
              .margin({ left: 10 })
          }
          .padding(5)

          .width('100%')

          // 三个按钮行
          Row() {
            Row() {
              Image($r('app.media.ic_bazi'))
                .width(30)
                .height(30)
                .margin(5)
              Text('训练营')
                .fontSize(15)
                .margin({ right: 5, top: 5, bottom: 5 })
                .fontColor(Color.White)
            }
            .justifyContent(FlexAlign.Center)
            .backgroundColor('#171F2A')
            .width(110)
            .height(40)
            .borderRadius(5)

            Row() {
              Image($r('app.media.ic_hole_heart'))
                .width(20)
                .height(18)
                .margin(5)
              Text('心愿单')
                .fontSize(15)
                .margin({ right: 5, top: 5, bottom: 5 })
                .fontColor(Color.White)
            }
            .justifyContent(FlexAlign.Center)
            .backgroundColor('#171F2A')
            .width(110)
            .height(40)
            .borderRadius(5)

            Row() {
              Image($r('app.media.ic_order_wa'))
                .width(30)
                .height(30)
                .margin(5)
              Text('订单')
                .fontSize(15)
                .margin({ right: 5, top: 5, bottom: 5 })
                .fontColor(Color.White)
            }
            .justifyContent(FlexAlign.Center)
            .backgroundColor('#171F2A')
            .width(110)
            .height(40)
            .borderRadius(5)
          }
          .justifyContent(FlexAlign.SpaceEvenly)
          .padding({ bottom: 15 })
          .width('100%')
        }
        .backgroundColor(Color.Black)
        .width('100%')
        .expandSafeArea([SafeAreaType.SYSTEM], [SafeAreaEdge.TOP, SafeAreaEdge.BOTTOM])

        // Swiper 轮播图
        Swiper() {
          Image($r('app.media.ic_wa_swiper1'))
            .width('100%')
            .height('100%')
            .objectFit(ImageFit.Cover)
          Image($r('app.media.ic_wa_swiper2'))
            .width('100%')
            .height('100%')
            .objectFit(ImageFit.Cover)
          Image($r('app.media.ic_wa_swiper3'))
            .width('100%')
            .height('100%')
            .objectFit(ImageFit.Cover)
          Image($r('app.media.ic_wa_swiper4'))
            .width('100%')
            .height('100%')
            .objectFit(ImageFit.Cover)
          Image($r('app.media.ic_wa_swiper5'))
            .width('100%')
            .height('100%')
            .objectFit(ImageFit.Cover)
        }
        .width('100%')
        .height(200)
        .autoPlay(true)
        .indicator(
          Indicator.dot()
            .selectedColor(Color.White)
            .color(Color.Gray)
            .itemWidth(6)
            .itemHeight(6)
        )

        // Tabs 内容区域
        Tabs({ index: this.selectedIndex }) {
          TabContent() {
            Column() {
              Row({ space: 7 }) {
                Text('每日商店')
                  .width(90)
                  .textAlign(TextAlign.Center)
                  .borderRadius(15)
                  .border({ width: 1, color: '#ccc' })
                  .height(30)
                  .backgroundColor(Color.White)
                Text('王国商店')
                  .fontColor('#ccc')
                  .width(90)
                  .textAlign(TextAlign.Center)
                  .borderRadius(15)
                  .border({ width: 1, color: '#ccc' })
                  .height(30)
                  .backgroundColor(Color.White)

                Blank()

                ClockUtil()
                Image($r('app.media.ic_wa_share'))
                  .width(15)
                  .height(15)
                  .margin({ left: 10 })
                  .bindSheet($$this.isShow, this.myBuilder(), { height: 300 })
                  .onClick(() => {
                    this.isShow = true
                  })
              }
              .padding({
                left: 10,
                right: 10,
                top: 10,
                bottom: 10
              })
              .width('100%')

              List() {
                ListItem() {
                  Image($r('app.media.ic_wa_gun1'))
                    .width('100%')
                    .height(135)
                    .borderRadius(10)
                    .objectFit(ImageFit.Cover)
                }
                .padding({ left: 10, right: 10, bottom: 10 })

                ListItem() {
                  Image($r('app.media.ic_wa_gun2'))
                    .width('100%')
                    .height(135)
                    .borderRadius(10)
                    .objectFit(ImageFit.Cover)
                }
                .padding({ left: 10, right: 10, bottom: 10 })

                ListItem() {
                  Image($r('app.media.ic_wa_gun3'))
                    .width('100%')
                    .height(135)
                    .borderRadius(10)
                    .objectFit(ImageFit.Cover)
                }
                .padding({ left: 10, right: 10, bottom: 10 })

                ListItem() {
                  Image($r('app.media.ic_wa_gun4'))
                    .width('100%')
                    .height(135)
                    .borderRadius(10)
                    .objectFit(ImageFit.Cover)
                }
                .padding({ left: 10, right: 10, bottom: 10 })
              }
              .width('100%')
              .layoutWeight(1)
              .listDirection(Axis.Vertical)
              .edgeEffect(EdgeEffect.Spring)
              .scrollBar(BarState.Off)
            }
            .width('100%')
            .height('100%')
            .backgroundColor('#F5F5F5')
          }
          .tabBar(this.tabBarBuilder('商店', '', 0))

          TabContent() {
            Column() {
              Text('战斗通行证内容')
                .fontSize(20)
                .margin(20)
            }
            .width('100%')
            .height('100%')
            .backgroundColor('#F5F5F5')
          }
          .tabBar(this.tabBarBuilder('战斗通行证', $r('app.media.ic_wa_what'), 1))

          TabContent() {
            Column() {
              Text('掌瓦通行证内容')
                .fontSize(20)
                .margin(20)
            }
            .width('100%')
            .height('100%')
            .backgroundColor('#F5F5F5')
          }
          .tabBar(this.tabBarBuilder('掌瓦通行证', '', 2))
        }
        .onChange((index: number) => {
          this.selectedIndex = index
        })
        .barMode(BarMode.Fixed)
        .barHeight(50)
        .layoutWeight(1) // 占据剩余空间
        .backgroundColor(Color.White)
      }
      .width('100%')
      .height('100%')

      .padding({ bottom: 20 }) // 为底部自定义Tab栏留出空间

      // 底部自定义Tab栏
      Row() {
        // Tab 1
        Column({ space: 4 }) {
          Image($r('app.media.ic_wa_home'))
            .width(24)
            .height(24)
            .fillColor('#1890ff')
          Text('首页')
            .fontSize(10)
            .fontColor('#1890ff')
        }
        .layoutWeight(1)
        .onClick(() => {
          // 处理点击事件
        })

        // Tab 2
        Column({ space: 4 }) {
          Image($r('app.media.ic_wa_contacts'))
            .width(24)
            .height(24)
            .fillColor('#ccc')
          Text('社区')
            .fontSize(10)
            .fontColor('#666')
        }
        .layoutWeight(1)
        .onClick(() => {
          // 处理点击事件
        })

        // Tab 2
        Column({ space: 4 }) {
          Text('+')
            .width(40)
            .height(40)
            .backgroundColor(Color.Red)
            .fontSize(20)
            .fontColor(Color.White)
            .textAlign(TextAlign.Center)
            .borderRadius(20)
        }
        .layoutWeight(1)
        .onClick(() => {
          // 处理点击事件
        })

        // Tab 3
        Column({ space: 4 }) {
          Image($r('app.media.ic_wa_fuli'))
            .width(24)
            .height(24)
          Text('福利')
            .fontSize(10)
            .fontColor('#666')
        }
        .layoutWeight(1)
        .onClick(() => {
          // 处理点击事件
        })

        // Tab 4
        Column({ space: 4 }) {
          Image($r('app.media.ic_wa_mine'))
            .width(24)
            .height(24)
            .fillColor('#666')
          Text('我的')
            .fontSize(10)
            .fontColor('#666')
        }
        .layoutWeight(1)
        .onClick(() => {
          // 处理点击事件
        })
      }
      .width('100%')
      .height(30)
      .backgroundColor(Color.White)
      .offset({ y: 35 })
      .padding({ top: 8, bottom: 8 })
      .border({ width: { top: 1 }, color: '#E5E5E5' })
    }
    .offset({ y: -35 })
    .width('100%')
    .height('100%')
    // .expandSafeArea([SafeAreaType.SYSTEM], [SafeAreaEdge.TOP, SafeAreaEdge.BOTTOM])
    .padding({ top: px2vp(this.topRectHeight), bottom: px2vp(this.bottomRectHeight) })
  }
}