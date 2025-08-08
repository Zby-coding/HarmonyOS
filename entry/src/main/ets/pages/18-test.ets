@Entry
@Component
struct DynamicImagePage {
  // 1. 将图片资源存储在数组中
  private Items: Array<Resource> = [
    $r('app.media.cat'),
    $r('app.media.pic'),
    $r('app.media.jay'),
  ];

  build() {
    Column({ space: 20 }) {
      ForEach(this.Items, (item: Resource, index: number) => {
        Image(item)
          .width(150)
          .height(150)
      }, (item: Resource, index: number) => index.toString())
    }
    .width('100%')
    .height('100%')
  }
}