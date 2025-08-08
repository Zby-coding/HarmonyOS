@Entry
@Component
struct DynamicImagePage {
  // 1. 将图片资源存储在数组中
  private imageResources: Resource[] = [
    $r('app.media.cat'),
    $r('app.media.pic'),
    $r('app.media.jay'),
  ];

  // 2. 定义一个状态变量作为索引
  @State currentIndex: number = 0;

  build() {
    Column({ space: 20 }) {
      Text(`当前图片索引: ${this.currentIndex}`)
        .fontSize(24)
        .fontWeight(FontWeight.Bold)

      // 3. 只渲染一个Image组件，其src是动态的
      Image(this.imageResources[this.currentIndex])
        .width('90%')
        .aspectRatio(1)
        .objectFit(ImageFit.Contain)

      // 4. 按钮改变索引
      Button('切换下一张图片')
        .fontSize(20)
        .onClick(() => {
          // 循环改变索引 0 -> 1 -> 2 -> 3 -> 0
          this.currentIndex = (this.currentIndex + 1) % this.imageResources.length;
        })
    }
    .width('100%')
    .height('100%')
    .padding(16)
    .justifyContent(FlexAlign.Center)
  }
}