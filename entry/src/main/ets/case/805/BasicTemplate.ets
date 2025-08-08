import { curves, router } from '@kit.ArkUI'
import http from '@ohos.net.http'


interface BookResponse {
  message: string
  data: Book[]
}

export interface Book {
  id: number
  bookname: string
  author: string
  publisher: string
}

export const creator: string = 'itheima'

@Entry
@Component
struct Day02_01_BookShelf {
  creator: string = creator
  @State books: Book[] = [{
    "id": 366351,
    "bookname": "《西游记》",
    "author": "吴承恩",
    "publisher": "人民文学出版社"
  }]
  @State isLoading: boolean = true
  req: http.HttpRequest = http.createHttp()

  getData(showLoading: boolean = false) {
    if (showLoading) this.isLoading = true
    this.req.request(`https://hmajax.itheima.net/api/books?creator=${this.creator}`)
      .then(res => {
        const bookResult = JSON.parse(res.result.toString()) as BookResponse
        this.books = bookResult.data
        if (showLoading) this.isLoading = false
      })
  }

  onPageShow(): void {
    this.getData(true)
  }

  build() {
    Column() {
      // 头部
      this.HeaderBuilder()
      LoadingProgress()
        .width(50)
        .visibility(this.isLoading === true ? Visibility.Visible : Visibility.None)
        .animation({ curve: curves.springMotion() })


      List({ space: 15 }) {
        ForEach(this.books, (item: Book) => {
          ListItem() {
            bookItem({ data: item })
          }
          .swipeAction({
            end: () => {
              this.itemEnd(item)
            },
            edgeEffect: SwipeEdgeEffect.Spring
          })
          .onClick(() => {

          })
        })
      }
      .visibility(this.isLoading === false ? Visibility.Visible : Visibility.None)
      .animation({ curve: curves.springMotion() })
      .padding(20)
    }
    .height('100%')
    .width('100%')
  }

  @Builder
  HeaderBuilder() {
    Row() {
      Image($r('app.media.ic_public_drawer_filled'))
        .width(20);

      Text('我的书架')
        .fontSize(25)

      Image($r('app.media.ic_public_add'))
        .width(20)
        .onClick(() => {
          router.pushUrl({
            url: 'pages/Day02_01_BookShelf_Add'
          })
        })
    }
    .width('100%')
    .justifyContent(FlexAlign.SpaceBetween)
    .height(60)
    .padding(10)
    .border({ width: { bottom: 2 }, color: '#f0f0f0' })
    .backgroundColor(Color.White)
  }

  @Builder
  itemEnd(item: Book) {
    Row() {
      Button('删除')
        .type(ButtonType.Normal)
        .backgroundColor('#da3231')
        .onClick(() => {
          AlertDialog.show({ message: '点了删除' })
        })
        .height('100%')
    }

  }
}

@Component
struct bookItem {
  data: Partial<Book> = {}

  build() {
    Row({ space: 10 }) {
      Image($r('app.media.ic_public_cover'))
        .width(108)
        .height(108)
      Column({ space: 5 }) {

        Text('书名：' + this.data.bookname)
          .fontSize(20)
        Text('作者：' + this.data.author)
          .fontSize(14)
          .fontColor(Color.Gray)
        Blank()
        Text('出版社: ' + this.data.publisher)
          .fontSize(14)
          .fontColor(Color.Gray)
      }
      .padding({ top: 10, bottom: 10 })
      .height(108)
      .alignItems(HorizontalAlign.Start)
    }
  }
}