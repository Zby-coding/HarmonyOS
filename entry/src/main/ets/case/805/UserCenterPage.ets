import picker from '@ohos.file.picker';
import fs from '@ohos.file.fs';
import { request } from '@kit.BasicServicesKit';
import { http } from '@kit.NetworkKit';
import { UserInfo, UserReponse } from './UserInfoPage';
import { promptAction, router } from '@kit.ArkUI';

const photoSelectOptions = new picker.PhotoSelectOptions();
photoSelectOptions.MIMEType = picker.PhotoViewMIMETypes.IMAGE_TYPE; // 过滤选择媒体文件类型为IMAGE
photoSelectOptions.maxSelectNumber = 1; // 选择媒体文件的最大数目


interface UploadResponse {
  body: string
}

interface ResponseBody {
  message: string
  data: BodyData
}

interface BodyData {
  url: string
}

interface EditResponse {
  message: string
}


@Entry
@Component
struct Day02_03_UserInfo_Edit {
  @State info: Partial<UserInfo> = {}
  genders: string[] = ['男', '女']

  aboutToAppear(): void {
    const req = http.createHttp()
    req.request('https://hmajax.itheima.net/api/settings?creator=' + 'zby', {
      method: http.RequestMethod.GET
    })
      .then(res => {
        // AlertDialog.show({ message: res.result.toString() })
        const userRes = JSON.parse(res.result.toString()) as UserReponse
        this.info = userRes.data
      })
  }

  build() {
    Column({ space: 20 }) {
      // 自定义导航栏
      this.navigationBuilder()
      // 头像
      this.avatarBuilder()
      // 信息
      Column({ space: 10 }) {
        Text('基本资料')
          .fontSize(20)
          .fontWeight(FontWeight.Bold)
        // 用户昵称
        Row() {
          TextLabel({ title: '昵称:' })
          TextInput({ text: $$this.info.nickname })
            .backgroundColor(Color.Transparent)
            .height(20)
            .padding(0)
            .fontSize(14)
        }

        Divider()
        // 有限
        Row() {
          TextLabel({ title: '邮箱:' })
          TextInput({ text: $$this.info.email })
            .backgroundColor(Color.Transparent)
            .height(20)
            .padding(0)
            .fontSize(14)
        }

        Divider()
        //  性别
        Row() {
          TextLabel({ title: '性别:' })
          Text(this.info.gender === 0 ? '男' : '女')
            .fontSize(14)
            .layoutWeight(1)
            .onClick(() => {
              TextPickerDialog.show({
                range: this.genders,
                selected: this.info.gender,
                canLoop: false,
                onAccept: (value: TextPickerResult) => {
                  // 设置select为按下确定按钮时候的选中项index，这样当弹窗再次弹出时显示选中的是上一次确定的选项
                  this.info.gender = value.index as number
                },
                onCancel: () => {
                  console.info("TextPickerDialog:onCancel()")
                },
                onChange: (value: TextPickerResult) => {
                  console.info("TextPickerDialog:onChange()" + JSON.stringify(value))
                }
              })
            })
          Image($r('app.media.ic_public_arrow_right'))
            .width(20)
            .fillColor(Color.Gray)
        }
        .width('100%')

        Divider()

        // 用户简介
        Column({ space: 10 }) {
          TextLabel({ title: '一句话介绍:' })
          TextInput({ text: $$this.info.desc })
            .backgroundColor(Color.Transparent)
            .height(20)
            .padding(0)
            .fontSize(14)
        }
        .alignItems(HorizontalAlign.Start)

        Divider()


      }
      .width('100%')
      .alignItems(HorizontalAlign.Start)
    }
    .padding(10)
  }

  @Builder
  avatarBuilder() {
    // 头像
    Stack() {
      Image(this.info.avatar)
        .width(70);
      Text()
        .size({ width: '100%', height: '100%' })
        .backgroundColor('rgba(0,0,0,0.4)');
      Image($r('app.media.ic_public_camera_filled'))
        .width(30)
        .fillColor(Color.White);
    }
    .width(70)
    .height(70)
    .borderRadius(35)
    .clip(true)
    .alignSelf(ItemAlign.Start)
    .onClick(async () => {

      // 获取选择的文件
      let uri: string = '';
      const photoViewPicker = new picker.PhotoViewPicker();
      const res = await photoViewPicker.select(photoSelectOptions)
      uri = res.photoUris[0];
      // AlertDialog.show({ message: '图片路径为:' + uri })
      if (uri === undefined) {
        return
      }

      // 将文件保存到缓存目录(只能上传在缓存目录中的文件)
      const context = getContext(this)
      const fileType = 'jpg'
      const fileName = Date.now() + '.' + fileType
      // 通过缓存路径+文件名 拼接出完整的路径
      const copyFilePath = context.cacheDir + '/' + fileName
      // 将文件 拷贝到 临时目录
      const file = fs.openSync(uri, fs.OpenMode.READ_ONLY)
      fs.copyFileSync(file.fd, copyFilePath)
      // AlertDialog.show({
      //   message: '拷贝到的临时目录为:' + copyFilePath
      // })

      // 上传文件
      let files: Array<request.File> = [
      // internal://cache/ 固定的，后面跟上 咱们上一步传的文件名即可
      // name 和接口文档的要求对上
        {
          filename: fileName,
          type: fileType,
          name: 'img',
          uri: `internal://cache/${fileName}`
        }
      ]

      let uploadConfig: request.UploadConfig = {
        url: 'https://hmajax.itheima.net/api/uploadimg',
        method: http.RequestMethod.POST,
        header: {
          // 和接口文档的要求的格式对象
          contentType: 'multipart/form-data',
        },
        files,
        data: []
      }
      request.uploadFile(context, uploadConfig)
        .then((res => {
          // 这里可以获取到响应的内容
          res.on('headerReceive', (value) => {

            // body 是 JSON
            const uploadRes = value as UploadResponse
            // 通过 JSON.parse 转为对应的数据
            const responseBody = JSON.parse(uploadRes.body) as ResponseBody
            // 获取咱们要的响应的 URL 即可
            console.log('responseBody:', responseBody.data.url)
            AlertDialog.show({
              message: JSON.stringify(value)
            })
            // 修改头像
            this.info.avatar = responseBody.data.url
          })
        }))
    })

  }

  @Builder
  navigationBuilder() {
    Row() {
      Image($r('app.media.ic_public_arrow_left'))
        .width(30)
        .onClick(() => {
          router.back()
        })
      Text('编辑资料')
        .layoutWeight(1)
        .textAlign(TextAlign.Center)
        .fontWeight(FontWeight.Bold)
        .fontSize(14)
      Text('保存')
        .fontColor('#448ef7')
        .fontWeight(FontWeight.Bold)
        .onClick(() => {
          const req = http.createHttp()
          req.request('https://hmajax.itheima.net/api/settings', {
            method: http.RequestMethod.PUT,
            header: {
              contentType: 'application/json'
            },
            extraData: {
              creator: 'zby',
              avatar: this.info.avatar,
              nickname: this.info.nickname,
              email: this.info.email,
              desc: this.info.desc,
              gender: this.info.gender,
            }
          })
            .then(res => {
              // AlertDialog.show({ message: JSON.stringify(res.result.toString()) })
              const editRes = JSON.parse(res.result.toString()) as EditResponse

              promptAction.showToast({
                message: editRes.message
              })
              setTimeout(() => {
                router.back()
              }, 1000)
            })
        })
    }
    .width('100%')
  }
}

@Component
struct TextLabel {
  title: string = ''

  build() {
    Text(this.title)
      .fontColor(Color.Gray)
      .fontSize(14)
      .width(75)
  }
}