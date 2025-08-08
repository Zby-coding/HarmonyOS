import http from '@ohos.net.http';
import { JSON } from '@kit.ArkTS';

const req = http.createHttp()

interface IRes {
  message: string
  list: string[]
}

@Entry
@Component
struct ListPage {
  @State list: string[][] = [['北京'], ['北京市'], ['朝阳区']];
  @State index: number[] = [0, 0, 0]
  @State moProvince: string = ''
  @State moCity: string = ''
  timeID: number = -1

  async aboutToAppear() {
    const resProvince = await req.request('https://hmajax.itheima.net/api/province')
    this.list[0] = (JSON.parse(resProvince.result.toString()) as IRes).list
    const resCity =
      await req.request(`https://hmajax.itheima.net/api/city?pname=${encodeURIComponent(this.list[0][0])}`)
    this.list[1] = (JSON.parse(resCity.result.toString()) as IRes).list
    const resArea =
      await req.request(`https://hmajax.itheima.net/api/area?pname=${encodeURIComponent(this.list[0][0])}&cname=${encodeURIComponent(this.list[1][0])}`)
    this.list[2] = (JSON.parse(resArea.result.toString()) as IRes).list
  }

  build() {
    Column() {
      TextPicker({ range: this.list, selected: $$this.index })
        .width('100%')
        .height(200)
        .canLoop(false)
        //todo 省改变时 改变市
        .onChange(async (value) => {
          clearTimeout(this.timeID)
          setTimeout(async () => {
            if (value[0] !== this.moProvince) {
              this.moProvince = value[0]
              const resCity =
                await req.request(`https://hmajax.itheima.net/api/city?pname=${encodeURIComponent(value[0])}`)
              this.list[1] = (JSON.parse(resCity.result.toString()) as IRes).list
              const resArea =
                await req.request(`https://hmajax.itheima.net/api/area?pname=${encodeURIComponent(value[0])}&cname=${encodeURIComponent(value[1][0])}`)
              this.list[2] = (JSON.parse(resArea.result.toString()) as IRes).list
            }
            //todo 市改变时 改变区
            if (value[1] !== this.moCity) {
              this.moCity = value[1]
              const resArea =
                await req.request(`https://hmajax.itheima.net/api/area?pname=${encodeURIComponent(value[0])}&cname=${encodeURIComponent(value[1])}`)
              this.list[2] = (JSON.parse(resArea.result.toString()) as IRes).list
            }
          }, 500)
        })
    }
    .height('100%')
    .width('100%')
  }
}