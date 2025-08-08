@Component
export struct TaskStatistics {
  build() {
    Row() {
      Column({ space: 10 }) {
        // 已完成的任务
        Column() {
          Image($r('app.media.list1_img'))
            .width(100)
          Text('已完成')
            .fontWeight(FontWeight.Bold)
            .fontSize(18)
            .margin({ left: 20 })
            .fontColor($r('app.color.text_color'))
          Text('0任务')
            .fontWeight(FontWeight.Bold)
            .fontSize(18)
            .margin({ left: 20 })
            .fontColor($r('app.color.text_color'))
        }
        .height(164)
        .width(168)
        .backgroundImage($r('app.media.list1'))
        .backgroundImageSize(ImageSize.Contain)
        .alignItems(HorizontalAlign.Start)

        //等待中
        Column({ space: 5 }) {
          Column() {
            Image($r('app.media.dengdaizhong'))
              .width(55)
              .margin(10)
            Text('等待中')
              .fontWeight(FontWeight.Bold)
              .fontSize(18)
              .margin({ left: 5 })
              .fontColor($r('app.color.text_color'))
            Text('2任务')
              .fontWeight(FontWeight.Bold)
              .fontSize(18)
              .margin({ left: 5 })
              .fontColor($r('app.color.text_color'))
          }
        }
        .height(128)
        .width(168)
        .backgroundImage($r('app.media.list4'))
        .backgroundImageSize(ImageSize.Cover)
        .alignItems(HorizontalAlign.Start)

      }
      .width('50%')
      .height('100%')

      Column({ space: 5 }) {
        Column() {
          Image($r('app.media.weiwancheng'))
            .width(55)
            .margin(10)
          Text('未完成')
            .fontWeight(FontWeight.Bold)
            .fontSize(18)
            .margin({ left: 15 })
            .fontColor($r('app.color.text_color'))
          Text('2任务')
            .fontWeight(FontWeight.Bold)
            .fontSize(18)
            .margin({ left: 15 })
            .fontColor($r('app.color.text_color'))
        }
        .alignItems(HorizontalAlign.Start)
        .height(128)
        .width(168)
        .backgroundImage($r('app.media.list2'))
        /**
         * ImageSize.Cover
         * 保持宽高比进行缩小或者放大，使得图片两边都大于或等于显示边界。
         */
        .backgroundImageSize(ImageSize.Cover)

        Column() {
          Column() {
            Image($r('app.media.list3_img'))
              .width(100)
            Text('未来任务')
              .fontWeight(FontWeight.Bold)
              .fontSize(18)
              .margin({ left: 20 })
              .fontColor($r('app.color.text_color'))
            Text('3任务')
              .fontWeight(FontWeight.Bold)
              .fontSize(18)
              .margin({ left: 20 })
              .fontColor($r('app.color.text_color'))
          }
        }
        .height(164)
        .width(168)
        .backgroundImage($r('app.media.list3'))
        .backgroundImageSize(ImageSize.Contain)
        .alignItems(HorizontalAlign.Start)
        /**
         * ImageSize.Contain
         * 保持宽高比进行缩小或者放大，使得图片完全显示在显示边界内。
         */
        .backgroundImageSize(ImageSize.Contain)
      }
      .width('50%')
      .height('100%')
    }
    .height(300)
    .width('100%')
  }
}