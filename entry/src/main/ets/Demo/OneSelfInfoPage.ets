@Entry
@Component

struct OneSelfInfoPage {
  @State currentTabIndex: number = 0; // 当前选中的tab索引
  build() {
    Column() {
      Column(){
        // 顶部固定区域
        Row() {
          Image($r('app.media.ic_arrow_left'))
            .width(30)
            .height(30)
            .margin({left:20,bottom:20,top:20,right:70})
          Text('个人信息')
            .fontSize(20)
            .fontColor(Color.White)
            .fontWeight(FontWeight.Bold)
            .align(Alignment.Center)
            .padding(15)
        }
        .width('100%')
        .height(60)
        .backgroundColor('#EF4444')
        // 头像
        Row() {
          Text('头像')
            .fontSize(15)
            .margin({left:20,top:15,bottom:15,right:160})
          Image($r('app.media.ic_avatar'))
            .width(60)
            .height(60)
            .margin(10)
          Image($r('app.media.ic_arrow_right'))
            .width(20)
            .fillColor('#999999')
        }
        .backgroundColor('#fff')
        .width('100%')
        .height(70)
        Divider()
          .height(2)        // 增加高度，更容易看到
          .color('#999999') // 使用更深的颜色
        //账号
        Row() {
          Text('账号')
            .fontSize(15)
            .margin({left:20,top:15,bottom:15,right:160})
          Row(){
            Text('DreamTear555')
              .fontSize(12)
              .fontColor('#999999')
            Image($r('app.media.ic_arrow_right'))
              .width(20)
              .fillColor('#999999')
          }
        }
        .backgroundColor('#fff')
        .width('100%')
        .height(50)
        Divider()
          .height(2)        // 增加高度，更容易看到
          .color('#999999') // 使用更深的颜色
        //昵称
        Row() {
          Text('昵称')
            .fontSize(15)
            .margin({left:20,top:15,bottom:15,right:160})
          Row(){
            Text('DreamTear')
              .fontSize(12)
              .fontColor('#999999')
            Image($r('app.media.ic_arrow_right'))
              .width(20)
              .fillColor('#999999')
          }
          .offset({x:20})
        }
        .backgroundColor('#fff')
        .width('100%')
        .height(50)
        Divider()
          .height(2)        // 增加高度，更容易看到
          .color('#999999') // 使用更深的颜色
        // 性别
        Row() {
          Text('性别')
            .fontSize(15)
            .margin({left:20,top:15,bottom:15,right:160})
          Row(){
            Text('男')
              .fontSize(12)
              .fontColor('#999999')
            Image($r('app.media.ic_arrow_right'))
              .width(20)
              .fillColor('#999999')
          }
          .offset({x:65})
        }
        .backgroundColor('#fff')
        .width('100%')
        .height(50)
        Divider()
          .height(2)        // 增加高度，更容易看到
          .color('#999999') // 使用更深的颜色
        // 生日
        Row() {
          Text('生日')
            .fontSize(15)
            .margin({left:20,top:15,bottom:15,right:160})
          Row(){
            Text('2000-02-02')
              .fontSize(12)
              .fontColor('#999999')
            Image($r('app.media.ic_arrow_right'))
              .width(20)
              .fillColor('#999999')
          }
          .offset({x:10})
        }
        .backgroundColor('#fff')
        .width('100%')
        .height(50)
        .margin({ top: 1, bottom: 1 }) // 确保有空间
        Divider()
          .height(2)        // 增加高度，更容易看到
          .color('#999999') // 使用更深的颜色
        // 城市
        Row() {
          Text('城市')
            .fontSize(15)
            .margin({left:20,top:15,bottom:15,right:160})
          Row(){
            Text('北京')
              .fontSize(12)
              .fontColor('#999999')
            Image($r('app.media.ic_arrow_right'))
              .width(20)
              .fillColor('#999999')
          }
          .offset({x:50})
        }
        .backgroundColor('#fff')
        .width('100%')
        .height(50)
        .margin({ bottom: 1 }) // 确保 Divider 有空间
        Divider()
          .height(2)        // 增加高度，更容易看到
          .color('#999999') // 使用更深的颜色
      }
      .width('100%')
      .backgroundColor('#fff')
      // 底部
      Row() {
        // 我的
        Column() {
        }
        .width('100%')
        .height(40)
        .backgroundColor('#F9FAFB')
        .offset({y:300})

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
  }
}