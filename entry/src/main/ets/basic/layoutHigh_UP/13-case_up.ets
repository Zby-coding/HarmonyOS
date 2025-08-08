import curves from '@ohos.curves'

/**
 * 携程 case
 */
@Entry
@Component
struct case_up {
  build() {
    Column() {
      Image($r('app.media.banner'))
        .width('100%')
        .borderRadius(5)
      Row() {
        Flex({ direction: FlexDirection.Row, justifyContent: FlexAlign.SpaceEvenly }) {
          Row() {
            Text('北京')
              .width(160)
              .height(32)
              .borderRadius(16)
              .fontColor('#6f4526')
              .linearGradient({
                direction: GradientDirection.Right,
                //浮点数 百分比 渐变从xx%多少的位置开始加入
                colors: [['#fffea', 0.1], ['#eebd9c', 0.8]]
              })
              .padding({ left: 60 })
              .offset({ x: -15 })
              .margin({ right: 10 })
              .fontWeight(FontWeight.Bold)
          }

          Stack() {
            Image($r('app.media.logoo'))
              .width(20)
              .height(20)
              .offset({ x: -67, y: 4 })
              .zIndex(1)
          }

          Text('口碑目的地')
            .width(180)
            .height(32)
            .fontColor('#ffc16f25')
            .borderRadius(16)
            .linearGradient({
              direction: GradientDirection.Right,
              //浮点数 百分比 渐变从xx%多少的位置开始加入
              colors: [['#fef6f0', 0.1], ['#fef6f0', 0.8]]
            })
            .offset({ x: 15 })
            .padding({ left: 45 })
            .fontWeight(FontWeight.Bold)
        }
      }.margin(20)

      Flex({ direction: FlexDirection.Row, justifyContent: FlexAlign.SpaceAround }) {
        Row({ space: 8 }) {
          Text('酒店')
            .layoutStyles()
            .margin({ left: 8 })
          Text('景点')
            .backgroundColor('#B97747')
            .borderRadius(5)
            .width(80)
            .height(40)
            .align(Alignment.Center)
            .padding({ left: 25 })
            .shadow({
              //模糊半径
              radius: 20,
              //阴影类型
              type: ShadowType.COLOR,
              //阴影颜色(第四个位置的参数为透明度)
              color: 'rgba(0,0,0,0.5)',
              //X轴偏移
              offsetX: 5,
              //Y轴偏移
              offsetY: 5,
              //是否内部填充 默认布尔值 为 false
              fill: false
            })
          Text('夜游')
            .layoutStyles()
          Text('美食')
            .layoutStyles()
        }
        .width('100%')
      }

      Column({ space: 15 }) {
        Row() {
          Row() {
            Image($r('app.media.fire'))
              .width(20)
              .align(Alignment.Start)
              .zIndex(1)
              .offset({ x: -5, y: -3 })
            Text(' 近期热门')
              .fontColor('#b97747')
          }
          .width('40%')

          Row({ space: 10 }) {
            Text('必打卡')
              .fontColor('#ccc')
            Text('滑雪')
              .fontColor('#ccc')
            Text('亲子')
              .fontColor('#ccc')
            Text('自然风光')
              .fontColor('#ccc')
          }
          .width(360)
        }.margin(15)

        Text('北京近期热门景点榜单')
          .fontSize(25)
          .fontColor('#ff54482a')
          .fontWeight(FontWeight.Bold)

        List() {
          ListItem() {
            Column() {
              Row() {
                Image($r('app.media.holiday'))
                  .width(90)
                  .margin(12)
                  .borderRadius(5)
                Column() {
                  Row() {
                    Row() {
                      Text('北京环球度假区')
                        .fontSize(17)
                        .fontWeight(FontWeight.Bold)
                        .offset({x:-35,y:-17})
                      Image($r('app.media.heart'))
                        .width(17)
                        .height(17)
                        .offset({x:70,y:-20})
                    }
                    .width(300)
                  }

                  Row() {
                    Text('🔥10')
                      .backgroundColor(Color.Orange)
                      .width(50)
                      .height(23)
                      .position({ x: -120, y: -10 })
                      .borderRadius(5)
                    Text('4.5分')
                      .fontColor('#ccc')
                      .fontSize(12)
                      .offset({ x: -60, y: -5 })
                      .fontWeight(FontWeight.Bold)
                    Text('1.8w点评')
                      .fontColor('#ccc')
                      .fontSize(12)
                      .fontWeight(FontWeight.Bold)
                      .offset({ x: -50, y: -5 })
                    Text('￥308起')
                      .fontColor('#ccc')
                      .fontSize(12)
                      .fontWeight(FontWeight.Bold)
                      .offset({ x: -45, y: -5 })
                  }

                  Row() {
                    Text('👍上榜理由:这个冬天来环球影城，一起沉浸在冬日独有的浪漫，漫步在雪花飞舞的冬天，创造专属于我们的浪漫冰雪！')
                      .fontSize(17)
                      .textOverflow({ overflow: TextOverflow.Ellipsis })
                      .maxLines(3)
                      .fontColor(Color.Brown)
                      .fontWeight(FontWeight.Bold)
                      .padding(5)
                  }
                  .width('100%')
                  .offset({y:10})
                  .backgroundColor('#f3fff1dc')
                  .borderRadius(10)
                  .margin({ right: 10, bottom: 5 })

                  Row() {
                    Row() {
                      Text('海湾乐园')
                        .fontSize(15)
                        .fontColor('#ccc')
                        .border({style:BorderStyle.Solid,color:'#ccc',radius:5,width:1})
                        .offset({x:-130,y:10})
                        .padding(3)

                    }
                    Row() {
                      Text('游乐园')
                        .fontSize(15)
                        .fontColor('#ccc')
                        .offset({x:-120,y:10})
                        .border({style:BorderStyle.Solid,color:'#ccc',radius:5,width:1})
                        .padding(3)
                    }
                  }
                  .margin({left:10,bottom:10})
                }
                //.width(360)
              }
              // .width(360)
              Row(){
                Image($r('app.media.loc'))
                  .width(15)
                  .height(15)
                  .offset({x:30,y:-27})
                Text(' 北京 · 果园环岛/通州区 据您36.7km')
                  .fontSize(12)
                  .fontColor('#ccc')
                  .offset({x:30,y:-25})
              }
            }
          }
          ListItem() {
            Column() {
              Row() {
                Image($r('app.media.holiday'))
                  .width(90)
                  .margin(12)
                  .borderRadius(5)
                Column() {
                  Row() {
                    Row() {
                      Text('北京环球度假区')
                        .fontSize(17)
                        .fontWeight(FontWeight.Bold)
                        .offset({x:-35,y:-17})
                      Image($r('app.media.heart'))
                        .width(17)
                        .height(17)
                        .offset({x:70,y:-20})
                    }
                    .width(300)
                  }

                  Row() {
                    Text('🔥10')
                      .backgroundColor(Color.Orange)
                      .width(50)
                      .height(23)
                      .position({ x: -120, y: -10 })
                      .borderRadius(5)
                    Text('4.5分')
                      .fontColor('#ccc')
                      .fontSize(12)
                      .offset({ x: -60, y: -5 })
                      .fontWeight(FontWeight.Bold)
                    Text('1.8w点评')
                      .fontColor('#ccc')
                      .fontSize(12)
                      .fontWeight(FontWeight.Bold)
                      .offset({ x: -50, y: -5 })
                    Text('￥308起')
                      .fontColor('#ccc')
                      .fontSize(12)
                      .fontWeight(FontWeight.Bold)
                      .offset({ x: -45, y: -5 })
                  }

                  Row() {
                    Text('👍上榜理由:这个冬天来环球影城，一起沉浸在冬日独有的浪漫，漫步在雪花飞舞的冬天，创造专属于我们的浪漫冰雪！')
                      .fontSize(17)
                      .textOverflow({ overflow: TextOverflow.Ellipsis })
                      .maxLines(3)
                      .fontColor(Color.Brown)
                      .fontWeight(FontWeight.Bold)
                      .padding(5)
                  }
                  .width('100%')
                  .offset({y:10})
                  .backgroundColor('#f3fff1dc')
                  .borderRadius(10)
                  .margin({ right: 10, bottom: 5 })

                  Row() {
                    Row() {
                      Text('海湾乐园')
                        .fontSize(15)
                        .fontColor('#ccc')
                        .border({style:BorderStyle.Solid,color:'#ccc',radius:5,width:1})
                        .offset({x:-130,y:10})
                        .padding(3)

                    }
                    Row() {
                      Text('游乐园')
                        .fontSize(15)
                        .fontColor('#ccc')
                        .offset({x:-120,y:10})
                        .border({style:BorderStyle.Solid,color:'#ccc',radius:5,width:1})
                        .padding(3)
                    }
                  }
                  .margin({left:10,bottom:10})
                }
                //.width(360)
              }
              // .width(360)
              Row(){
                Image($r('app.media.loc'))
                  .width(15)
                  .height(15)
                  .offset({x:30,y:-27})
                Text(' 北京 · 果园环岛/通州区 据您36.7km')
                  .fontSize(12)
                  .fontColor('#ccc')
                  .offset({x:30,y:-25})
              }
            }
          }
          ListItem() {
            Column() {
              Row() {
                Image($r('app.media.holiday'))
                  .width(90)
                  .margin(12)
                  .borderRadius(5)
                Column() {
                  Row() {
                    Row() {
                      Text('北京环球度假区')
                        .fontSize(17)
                        .fontWeight(FontWeight.Bold)
                        .offset({x:-35,y:-17})
                      Image($r('app.media.heart'))
                        .width(17)
                        .height(17)
                        .offset({x:70,y:-20})
                    }
                    .width(300)
                  }

                  Row() {
                    Text('🔥10')
                      .backgroundColor(Color.Orange)
                      .width(50)
                      .height(23)
                      .position({ x: -120, y: -10 })
                      .borderRadius(5)
                    Text('4.5分')
                      .fontColor('#ccc')
                      .fontSize(12)
                      .offset({ x: -60, y: -5 })
                      .fontWeight(FontWeight.Bold)
                    Text('1.8w点评')
                      .fontColor('#ccc')
                      .fontSize(12)
                      .fontWeight(FontWeight.Bold)
                      .offset({ x: -50, y: -5 })
                    Text('￥308起')
                      .fontColor('#ccc')
                      .fontSize(12)
                      .fontWeight(FontWeight.Bold)
                      .offset({ x: -45, y: -5 })
                  }

                  Row() {
                    Text('👍上榜理由:这个冬天来环球影城，一起沉浸在冬日独有的浪漫，漫步在雪花飞舞的冬天，创造专属于我们的浪漫冰雪！')
                      .fontSize(17)
                      .textOverflow({ overflow: TextOverflow.Ellipsis })
                      .maxLines(3)
                      .fontColor(Color.Brown)
                      .fontWeight(FontWeight.Bold)
                      .padding(5)
                  }
                  .width('100%')
                  .offset({y:10})
                  .backgroundColor('#f3fff1dc')
                  .borderRadius(10)
                  .margin({ right: 10, bottom: 5 })

                  Row() {
                    Row() {
                      Text('海湾乐园')
                        .fontSize(15)
                        .fontColor('#ccc')
                        .border({style:BorderStyle.Solid,color:'#ccc',radius:5,width:1})
                        .offset({x:-130,y:10})
                        .padding(3)

                    }
                    Row() {
                      Text('游乐园')
                        .fontSize(15)
                        .fontColor('#ccc')
                        .offset({x:-120,y:10})
                        .border({style:BorderStyle.Solid,color:'#ccc',radius:5,width:1})
                        .padding(3)
                    }
                  }
                  .margin({left:10,bottom:10})
                }
                //.width(360)
              }
              // .width(360)
              Row(){
                Image($r('app.media.loc'))
                  .width(15)
                  .height(15)
                  .offset({x:30,y:-27})
                Text(' 北京 · 果园环岛/通州区 据您36.7km')
                  .fontSize(12)
                  .fontColor('#ccc')
                  .offset({x:30,y:-25})
              }
            }
          }
        }
        .width('100%')
        .backgroundColor('#fff')
        .shadow({
          //模糊半径
          radius: 20,
          //阴影类型
          type: ShadowType.COLOR,
          //阴影颜色(第四个位置的参数为透明度)
          color: 'rgba(0,0,0,1)',
          //X轴偏移
          offsetX: 5,
          //Y轴偏移
          offsetY: 5,
          //是否内部填充 默认布尔值 为 false
          fill: false
        })
      }
    }
  }
}


@Styles
function layoutStyles() {
  .backgroundColor('#fefefe')
  .borderRadius(5)
  .width(80)
  .height(40)
  .align(Alignment.Center)
  .padding({ left: 25 })
  .shadow({
    //模糊半径
    radius: 20,
    //阴影类型
    type: ShadowType.COLOR,
    //阴影颜色(第四个位置的参数为透明度)
    color: 'rgba(0,0,0,0.5)',
    //X轴偏移
    offsetX: 5,
    //Y轴偏移
    offsetY: 5,
    //是否内部填充 默认布尔值 为 false
    fill: false
  })
}
