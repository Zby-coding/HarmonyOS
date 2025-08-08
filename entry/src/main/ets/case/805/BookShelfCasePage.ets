import http from '@ohos.net.http'
import { Book } from './BasicTemplate'
import { promptAction, router } from '@kit.ArkUI'
import axios, { AxiosResponse } from '@ohos/axios'

interface GetBookResponse {
  message: string
  data: Book
}

interface BookInfo {
  id: number
}

interface EditBookResponse {
  message: string
  data: Book
}

interface EditSubmit {
  bookname: string
  author: string
  publisher: string
}

const req = axios.create({
  baseURL: 'https://hmajax.itheima.net/'
})

@Entry
@Component
struct Day04_04_BookShelf_Add {
  @State bookname: string = ''
  @State author: string = ''
  @State publisher: string = ''
  bookId: number = 0
  req: http.HttpRequest = http.createHttp()

  async getBook() {
    this.bookId = (router.getParams() as BookInfo).id
    const getBookRes: AxiosResponse<GetBookResponse> =
      await req<GetBookResponse, AxiosResponse<GetBookResponse>, null>({
        url: `/api/books/${this.bookId}`
      })
    promptAction.showToast({
      message: getBookRes.data.message
    })
    this.bookname = getBookRes.data.data.bookname
    this.author = getBookRes.data.data.author
    this.publisher = getBookRes.data.data.publisher
  }

  aboutToAppear(): void {
    this.getBook()
  }

  build() {
    Navigation() {
      Column({ space: 10 }) {
        Row() {
          Text('图书姓名:')
          TextInput({
            placeholder: '请输入图书名字',
            text: $$this.bookname
          })
            .height(30)
            .backgroundColor(Color.Transparent)
            .layoutWeight(1)
            .padding({ left: 10, top: 0, bottom: 0 })
        }

        Divider()
        Row() {
          Text('图书作者:')
          TextInput({
            placeholder: '请输入图书作者',
            text: $$this.author
          })
            .height(30)
            .backgroundColor(Color.Transparent)
            .layoutWeight(1)
            .padding({ left: 10, top: 0, bottom: 0 })
        }

        Divider()
        Row() {
          Text('图书出版社:')
          TextInput({
            placeholder: '请输入图书出版社',
            text: $$this.publisher
          })
            .height(30)
            .backgroundColor(Color.Transparent)
            .layoutWeight(1)
            .padding({ left: 10, top: 0, bottom: 0 })
        }

        Divider()


        Button('保存')
          .width('100%')
          .margin({ top: 20 })
          .type(ButtonType.Normal)
          .borderRadius(10)
          .onClick(async () => {

            const editRes: AxiosResponse<EditBookResponse> =
              await req<EditBookResponse, AxiosResponse<EditBookResponse>, EditSubmit>({
                url: `api/books/${this.bookId}`,
                method: http.RequestMethod.PUT,
                data: {
                  bookname: this.bookname,
                  author: this.author,
                  publisher: this.publisher,
                }
              })
            promptAction.showToast({
              message: editRes.data.message
            })
            setTimeout(() => {
              router.back()
            }, 1000)
          })

      }
      .padding(20)
    }
    .title('修改图书')
    .titleMode(NavigationTitleMode.Mini)
    .backButtonIcon($r('app.media.ic_public_arrow_left'))
  }
}