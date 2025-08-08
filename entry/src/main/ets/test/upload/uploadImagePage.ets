import { photoAccessHelper } from '@kit.MediaLibraryKit';

@Entry
@Component
struct UploadImagePage {
  @State src: string = '';

  async uploadImage() {
    const photoPicker = new photoAccessHelper.PhotoViewPicker();
    let PhotoSelectOptions: photoAccessHelper.PhotoSelectOptions = {
      isEditSupported: true, //todo 是否支持编辑
      isOriginalSupported: true, //todo 是否支持原图
      subWindowName: '上传图片',
      completeButtonText: photoAccessHelper.CompleteButtonText.TEXT_DONE
    }
    let resp = await photoPicker.select(PhotoSelectOptions)
    this.src = resp.photoUris[0]

  }

  build() {
    Column() {
      Button('上传图片').onClick(() => {
        this.uploadImage()
      })
      Image(this.src)
        .width(100)
        .height(100)
    }
    .height('100%')
    .width('100%')
    .justifyContent(FlexAlign.Center)
    .alignItems(HorizontalAlign.Center)
  }
}