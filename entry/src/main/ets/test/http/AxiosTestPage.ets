import axios, { AxiosResponse } from '@ohos/axios';

export interface BookData {
  /**
   * 响应数组
   */
  data: Datum[];

  /**
   * 响应消息
   */
  message: string;
}

export interface Datum {
  /**
   * 图书作者
   */
  author: string;

  /**
   * 图书名字
   */
  bookname: string;

  /**
   * 图书id
   */
  id: number;

  /**
   * 图书出版社
   */
  publisher: string;
}


@Entry
@Component
struct AxiosTestPage {
  @State message: string = 'Hello World';
  @State bookData: Datum[] = []

  aboutToAppear(): void {
    this.getBooks()
  }

  async getBooks() {
    let resp: AxiosResponse<BookData> =
      await axios.get<string, AxiosResponse<BookData>, null>('https://hmajax.itheima.net/api/books?creator=老李')
    this.bookData = resp.data.data
    console.log(JSON.stringify(this.bookData))
  }

  build() {
    Column() {
      List() {
        ForEach(this.bookData, (item: Datum, index: number) => {
          ListItem() {
            Row() {
              Image($r('app.media.loading_dog_3'))
                .width(90)
                .height(90)
              Column({ space: 10 }) {
                Row() {
                  Text('书名:')
                  Text(item.bookname)
                }
                .width('50%')

                Row() {
                  Text('作者:')
                  Text(item.author)
                }
                .width('50%')

                Row() {
                  Text('出版社:')
                  Text(item.publisher)
                }
              }
              .justifyContent(FlexAlign.Start)
              .alignItems(HorizontalAlign.Start)
              .height(90)
              .width('60%')
              .padding(10)
            }
          }

        })
      }

    }
    .height('100%')
    .width('100%')
  }
}