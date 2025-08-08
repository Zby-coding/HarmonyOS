import axios, { AxiosResponse } from '@ohos/axios';

export interface IRes {
  code: number;
  data: string[];
  msg: string;

}

const req = axios.create({ baseURL: 'https://api-vue-base.itheima.net/api', timeout: 5000 })

@Entry
@Component
struct AxiosPage {
  @State message: string = 'Hello World';

  build() {
    Column() {
      Button('1-点我')
        .alignSelf(ItemAlign.Center)
        .onClick(async (event: ClickEvent) => {
          const res: AxiosResponse<string> =
            await axios({ url: 'https://api-vue-base.itheima.net/api/joke', method: 'get' })
          AlertDialog.show({ message: res.data })
          console.log(' -----> ', res.data)
        }).width(200)
      Button('2-点我')
        .alignSelf(ItemAlign.Center)
        .onClick(async (event: ClickEvent) => {
          const res: AxiosResponse<IRes> = await req.get<null, AxiosResponse<IRes>, null>('/joke/list', {
            params: {
              num: 10
            }
          })
          AlertDialog.show({ message: JSON.stringify(res.data.data), alignment: DialogAlignment.Center })
        })
    }
    .width('100%')
    .justifyContent(FlexAlign.Center)
    .alignItems(HorizontalAlign.Center)
    .padding(30)
  }
}