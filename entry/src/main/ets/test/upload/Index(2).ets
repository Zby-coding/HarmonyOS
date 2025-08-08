import { photoAccessHelper } from '@kit.MediaLibraryKit';
import { fileIo } from '@kit.CoreFileKit';
import { request } from '@kit.BasicServicesKit';
import { http } from '@kit.NetworkKit';
import { image } from '@kit.ImageKit';
import { common } from '@kit.AbilityKit';
import { JSON } from '@kit.ArkTS';

interface IHttp {
  headers: string
  body: string
}

interface IBody {
  message: string
  data: IData
}

interface IData {
  url: string
}

@Entry
@Component
struct Index {
  @State src: string = ''

  async upPhoto() {

    let photoPicker = new photoAccessHelper.PhotoViewPicker(); // todo 创建图片选择器
    let options: photoAccessHelper.PhotoSelectOptions = {
      isEditSupported: true, // 是否支持图片编辑
      isOriginalSupported: true, // 是否支持原图
      subWindowName: '上传图片',
      completeButtonText: photoAccessHelper.CompleteButtonText.TEXT_DONE// 完成按钮

    } // todo 图片选择器配置项
    const res = await photoPicker.select(options) // todo 调用图片选择器

    const ctx = this.getUIContext().getHostContext() as common.UIAbilityContext // 获取Context
    const filename = Date.now() + '.jpeg' // todo 文件名
    const filepath = ctx?.cacheDir + '/' + filename //todo  文件路径
    const file = fileIo.openSync(res.photoUris[0], fileIo.OpenMode.READ_ONLY) // todo 打开文件的只读权限
    // fileIo.copyFileSync(file.fd, filepath) // todo 复制文件到沙箱
    const imagePacker = image.createImagePacker() // todo 建图像编码ImagePacker对象
    const imageSource = image.createImageSource(file.fd) //todo 创建ImageSource对象
    // todo 压缩图片
    const tp = await imagePacker.packToData(imageSource, {
      format: 'image/jpeg',
      quality: 50
    })
    const file1 = fileIo.openSync(filepath, fileIo.OpenMode.CREATE | fileIo.OpenMode.READ_WRITE)
    fileIo.writeSync(file1.fd, tp)

    // todo 上传文件
    const task = await request.uploadFile(ctx!, {
      url: 'https://hmajax.itheima.net/api/uploadimg',
      header: {
        ContentType: 'multipart/form-data'
      },
      method: http.RequestMethod.POST,
      files: [
        {
          filename: filename, // 文件名
          uri: `internal://cache/${filename}`, // 文件路径
          type: filename.split('.')[1], // 文件类型
          name: 'img'// 参数 看接口
        }
      ],
      data: []// todo 额外数据
    })

    task.on('complete', () => {
      AlertDialog.show({ message: '上传成功', alignment: DialogAlignment.Center })
    })

    task.on('headerReceive', (res) => {
      console.log(' -----> ', JSON.stringify(res))
      const httpRes = res as IHttp
      const body = JSON.parse(httpRes.body.toString()) as IBody
      this.src = body.data.url
    })

    task.on('fail', (res) => {
      AlertDialog.show({ message: JSON.stringify(res), alignment: DialogAlignment.Center })
    })
    // catch((err: BusinessError) => {
    //   AlertDialog.show({ message: JSON.stringify(res), alignment: DialogAlignment.Center })
    // })

  }

  build() {


    Column() {
      Button('上传图片').onClick(() => {
        this.upPhoto()
      })

      Image(this.src).width(200).aspectRatio(1)
    }
    .width('100%')
    .height('100%')
    .justifyContent(FlexAlign.Center)
    .alignItems(HorizontalAlign.Center)

  }
}