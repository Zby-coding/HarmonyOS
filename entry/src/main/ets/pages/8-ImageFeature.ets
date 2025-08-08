@Entry
@Component
struct Index {
  @State message: string = 'Hello World';

  build() {
    Column() {
      //正方形图片设置宽高比1:1，会导致图片显示不全
      Image($r('app.media.cat'))
        .width(200)
        .aspectRatio(1)
      // 网络图片
      Image('https://www.itheima.com/images/logo.png')
        .width(200)
      //长方形图片设置宽高比1:1，会导致图片显示不全

    }
  }
}