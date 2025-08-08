@Entry
@Component
struct Index {
  @State message: string = 'Hello World';

  build() {
    Column() {
      Image('https: //www.itheima.com/images/logo.png')
        .width(200)
        //占位图 加载不出来则加载.alt()方法中传入的图片
        .alt($r('app.media.startIcon'))

    }
  }
}