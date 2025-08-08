interface card {
  title: string;
  more: string;
  question: string;
  answerCount: number;
  followCount: number;
}

@Entry
@Component
struct Index {
  @State isOn: boolean = true
  @State isShow: boolean = false
  private cardList: card[] = [
    {
      title: '创作灵感',
      more: '查看更多',
      question: '有贷款还能再贷款吗？',
      answerCount: 260,
      followCount: 281
    },
    {
      title: '生活常识',
      more: '查看更多',
      question: '每天喝咖啡对身体有害吗？',
      answerCount: 134,
      followCount: 412
    },
    {
      title: '理财经验',
      more: '查看更多',
      question: '如何科学地进行家庭理财？',
      answerCount: 98,
      followCount: 356
    },
    {
      title: '健康养生',
      more: '查看更多',
      question: '晚上跑步和早上跑步哪个更好？',
      answerCount: 187,
      followCount: 299
    }
  // 可以继续添加更多卡片
  ];

  // 弹窗内容的UI组件
  @Builder
  buildSheetContent(onClose: () => void) {
    Column() {
      // --- 使用正确的组件来创建顶部拖动条 ---
      Row()
        .width(40)
        .height(4)
        .borderRadius(2)
        .backgroundColor(Color.Gray)
        .margin({ top: 10, bottom: 20 })
      // "你已加入知乎0天" 和 "草稿"
      Row({ space: 8 }) {
        // ... 这部分的UI布局 ...
        Image($r('app.media.ic_zhi'))
          .width(30)
          .height(30)
        Text('你已加入知乎 0 天')
          .textAlign(TextAlign.Start)
          .layoutWeight(1)
        Row() {
          Image($r('app.media.ic_caogao'))
            .width(20)
            .height(20)
            .fillColor(Color.Gray)
          Text('草稿')
            .fontColor('#ccc')
            .fontSize(15)
            .margin({ left: 10 })
        }
      }
      .justifyContent(FlexAlign.SpaceBetween)
      .width('90%')
      .margin({ bottom: 20 })

      // "提个问题" 和 "回答问题"
      Row({ space: 5 }) {
        // ... 这部分的UI布局 ...
        Row() {
          Image($r('app.media.ic_what'))
            .width(30)
            .height(30)
            .alignSelf(ItemAlign.Start)
            .offset({ x: 40, y: 25 })
            .zIndex(1)
          Button('提个问题')
            .backgroundColor('#E6F9F7')
            .width(160)
            .height(80)
            .fontWeight(FontWeight.Bold)
            .fontColor(Color.Black)
        }
        .alignSelf(ItemAlign.Start)
        .offset({ x: -30 })

        Row() {
          Image($r('app.media.ic_book'))
            .width(30)
            .height(30)
            .alignSelf(ItemAlign.Start)
            .offset({ x: 40, y: 25 })
            .zIndex(1)
          Button('回答问题')
            .backgroundColor('#E8F2FE')
            .width(160)
            .height(80)
            .fontWeight(FontWeight.Bold)
            .fontColor(Color.Black)
        }
        .alignSelf(ItemAlign.Start)
        .offset({ x: -55 })
        .layoutWeight(1)
      }
      .width('90%')
      .height(100)
      .margin({ bottom: 5 })

      // 其他小图标按钮...
      Row({ space: 15 }) {
        Column({ space: 10 }) {
          Image($r('app.media.ic_idea'))
            .width(50)
          Text('发想法')
            .fontSize(15)
            .fontWeight(FontWeight.Bold)
        }

        Column({ space: 10 }) {
          Image($r('app.media.ic_article'))
            .width(50)
          Text('写文章')
            .fontSize(15)
            .fontWeight(FontWeight.Bold)
        }

        Column({ space: 10 }) {
          Image($r('app.media.ic_video'))
            .width(50)
          Text('发视频')
            .fontSize(15)
            .fontWeight(FontWeight.Bold)
        }
        .offset({ y: -5 })

        Column({ space: 10 }) {
          Image($r('app.media.ic_live'))
            .width(50)
          Text('开直播')
            .fontSize(15)
            .fontWeight(FontWeight.Bold)
        }
      }
      .width('100%')
      .layoutWeight(1)
      .justifyContent(FlexAlign.SpaceEvenly)

      // 创作灵感部分...
      Column() {
        Swiper() {
          ForEach(this.cardList, (item: card, index: number) => {
            Column({ space: 12 }) {
              //顶部
              Row() {
                Text(item.title)
                  .fontSize(14)
                  .fontWeight(FontWeight.Medium)
                  .fontColor('#888')
                  // .margin({ left: 10 })
                  .textAlign(TextAlign.Start)
                  .layoutWeight(1)
                Text('查看更多')
                  .fontSize(12)
                  .fontColor('#aaa')
                  .margin({ right: 10 })
                  .textAlign(TextAlign.End)
                Image($r('app.media.ic_arrow_right'))
                  .width(15)
                  .fillColor(Color.Grey)
                  .align(Alignment.TopEnd)
              }
              .width('100%') // 关键：撑满父容器
              .padding({ bottom: 10 }) // 距离父容器边缘10

              Column() {
                Text(item.question)
                  .fontSize(18)
                  .fontWeight(FontWeight.Bold)
                  .width('100%')
                  .textAlign(TextAlign.Start)
              }
              .margin({ top: -10, bottom: 5 })


              //底部
              Row() {
                Text(`${item.answerCount}个回答  ${item.followCount}人关注`)
                  .fontSize(13)
                  .fontColor('#888')
                Button('✏️ 写回答')
                  .backgroundColor('#e6f0ff')
                  .fontColor('#1677ff')
                  .fontSize(14)
                  .borderRadius(20)
                  .padding({
                    left: 16,
                    right: 16,
                    top: 6,
                    bottom: 6
                  })
              }
              .width('100%')
              // .padding(20)
              .justifyContent(FlexAlign.SpaceBetween)
              .alignItems(VerticalAlign.Center)
            }
            .padding(20)
          })
        }
        .index(0)
        .autoPlay(false)
        .loop(false)
        // 显示底部指示器
        .indicator(true)
        .width('95%')
        .height(150)
        .border({ width: 2, color: Color.Black })
        .borderRadius(20)
        .backgroundColor(Color.White)
        .margin({ bottom: 5 })
      }

    }
    .width('100%')
    .backgroundColor(Color.White)
    // 设置顶部圆角
    .border({
      width: 1,
      radius: { topLeft: 20, topRight: 20 }
    })
  }

  // 页面
  build() {
    Column() {
      Row() {
        Image($r('app.media.ic_list'))
          .width('22')
          .align(Alignment.TopEnd)
          .offset({ x: 150 })
      }

      Tabs() {
        TabContent() {
          Column({ space: 20 }) {
            Image($r('app.media.ic_homePage'))
              .alignSelf(ItemAlign.Stretch)
              .width('100%')
              .height('30%')
            Text('经验: 推荐适合夏季的养生食谱')
              .backgroundColor(Color.White)    // 关键：设置白色背景，解决边框变浅问题
              .fontSize(15)
              .width(270)
              .textAlign(TextAlign.Center)
              .textStyle()
            Text('经验: 适合编程初学者的书有哪些？')
              .width(320)
              .fontSize(15)
              .textAlign(TextAlign.Center)
              .textStyle()
            Text('研究: 以 ⌈低空经济⌋ 为主体构思论文框架')
              .width(340)
              .fontSize(15)
              .textAlign(TextAlign.Center)
              .textStyle()
            Text('观点: 人活着的意义是什么？')
              .fontSize(15)
              .width(250)
              .textAlign(TextAlign.Center)
              .textStyle()
            Row() {
              Row() {
                Image($r('app.media.ic_lights'))
                  .height(15)
                Column() {
                  Text('深度思考')
                    .fontSize(12)
                    .fontWeight(FontWeight.Bold)
                  Text('DeepSeek-R1')
                    .fontSize(12)
                    .fontColor(Color.Gray)
                }

                Row() {
                  Toggle({ type: ToggleType.Switch, isOn: this.isOn })
                    .selectedColor('#6A5ACD')
                    .switchPointColor(Color.White)
                    .width(30)
                    .height(15)
                    .onChange((isOn: boolean) => {
                      this.isOn = isOn
                      if (isOn) {
                        console.log('开关已开启')
                      } else {
                        console.log('开关已关闭');
                      }
                    })
                }
              }
              .alignSelf(ItemAlign.Start)
              .margin({ left: 15, top: 10 })
              .backgroundColor('#F7F7F7')
              .borderRadius(15)
              .height(45)
              .width(130)

              Row() {
                Image($r('app.media.ic_icon_five'))
                  .width(120)
              }
              .alignSelf(ItemAlign.Start)
              .margin({ left: 10, top: 10 })
              .backgroundColor('#F7F7F7')
              .borderRadius(15)
              .height(45)
              .width(130)
            }
            .alignSelf(ItemAlign.Start)

            Row() {
              TextInput({ placeholder: '输入你的问题，使用@提问答主/知识库' })
                .width(340)
                .height(50)
                .backgroundColor(Color.White)
                .border({ width: 1, color: '#ccc' })
                .borderRadius(10)
              Image($r('app.media.attachment'))
                .fillColor(Color.Black)
                .width(30)
                .offset({ x: -30 })
            }
            .alignSelf(ItemAlign.Baseline)
            .margin({ left: 10, right: 10 })

            Row() {
            }
            .backgroundColor('#F7F7F7')
            .width('100%')
            .height(5)
          }
          .justifyContent(FlexAlign.Start)
          .width('100%')
          .height('100%')
          .padding({ top: 20, bottom: 20 }) // 增加上下内边距，更美观
          .linearGradient({
            // 关键：使用 .linearGradient() 属性，而不是 .backgroundColor()
            angle: 180,
            colors: [
              ['#F0F4FF', 0.0],
              ['#F8FAFF', 0.6],
              ['#FFFFFF', 1.0]
            ]
          })

          // .backgroundColor(Color.White) // 关键：设置白色背景，解决边框变浅问题
        }
        .tabBar(this.tabBarBuilder($r('app.media.ic_home'), '首页'))

        TabContent() {

        }
        .tabBar(this.tabBarBuilder($r('app.media.ic_direct'), '直达'))

        // --- 关键修改在这里 ---
        TabContent() {

        }
        // 出发弹窗
        .tabBar(this.tabBarButtonBuilder())

        TabContent() {

        }
        .tabBar(this.tabBarBuilder($r('app.media.ic_msg'), '消息'))

        TabContent() {

        }
        .tabBar(this.tabBarBuilder($r('app.media.ic_me'), '我的'))
      }
      // --- 关键：使用 bindSheet 绑定弹窗 --
      .bindSheet(this.isShow, this.buildSheetContent(() => {
        this.isShow = false
      }), {
        height: '60%', // 弹窗高度
        backgroundColor: Color.Transparent,
        dragBar: false,
        showClose: false,
        // 点击遮罩层或向下滑动关闭时，自动更新
        onDisappear: () => {
          this.isShow = false
        }
      })
      .barPosition(BarPosition.End)
      .divider({
        color: Color.Transparent, // 关键：设置分割线透明
        strokeWidth: 0,
      })
      // --- 关键修复：添加这一行 ---
      .linearGradient({
        // 关键：使用 .linearGradient() 属性，而不是 .backgroundColor()
        angle: 180,
        colors: [
          ['#F0F4FF', 0.0],
          ['#F8FAFF', 0.6],
          ['#FFFFFF', 1.0]
        ]
      })
    }
    .width('100%')
    .height('100%')
    .expandSafeArea([SafeAreaType.SYSTEM], [SafeAreaEdge.TOP, SafeAreaEdge.BOTTOM])
    .linearGradient({
      // 关键：使用 .linearGradient() 属性，而不是 .backgroundColor()
      angle: 180,
      colors: [
        ['#F0F4FF', 0.0],
        ['#F8FAFF', 0.6],
        ['#FFFFFF', 1.0]
      ]
    })
  }

  @Builder
  tabBarBuilder(img: ResourceStr, text: string) {
    Column() {
      Image(img)
        .width(30)
      Text(text)
    }
  }

  @Builder
  tabBarButtonBuilder() {
    Column() {
      Button('+')
        .fontSize(25)
        .width(40)
        .height(40)
        .fontWeight(FontWeight.Bold)
        .fontColor(Color.White)
        .padding(5)
        .borderRadius(20)
        // --- 关键：使用 bindSheet 绑定弹窗 ---
        .onClick(() => {
          this.isShow = true
        })
    }
  }

  @Styles
  textStyle(){
    .backgroundColor(Color.White)
    .height(45)
    .borderRadius(22.5)
    .border({ color: '#ccc', width: 1 })
    .padding(15)
  }
}