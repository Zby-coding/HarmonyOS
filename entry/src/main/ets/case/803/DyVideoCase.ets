import { GlobalStateDialog, GlobalStateDialogManager, ShortVideo } from 'shortvideo';
import emitter from '@ohos.events.emitter';

@Entry
@Component
struct DyVideoCase {
  onBackPress(): void | boolean {
    if (AppStorage.get('isShowGlobalStateDialog')) {
      let innerEvent: emitter.InnerEvent = { eventId: 8 };
      let eventData: emitter.EventData = {
        data: {
          'backPressed': true
        }
      }
      emitter.emit(innerEvent, eventData);
      return true;
    }
  }

  aboutToAppear(): void {
    GlobalStateDialogManager.getGlobalStateDialogNodeController().setUIContext(this.getUIContext());
  }

  build() {
    /**
     * 功能描述：短视频切换在应用开发中是一种常见场景，上下滑动可以切换视频，十分方便。本模块基于Swiper组件和Video组件实现短视频切换功能。评论区弹窗请参考评论组件案例实现。
     * 参数介绍：无
     * README：https://gitee.com/harmonyos-cases/cases/blob/master/CommonAppDevelopment/feature/shortvideo/README.md
     */
    Stack() {
      ShortVideo()
      GlobalStateDialog()
    }.width('100%')
    .height('100%')
    .alignContent(Alignment.BottomEnd)

  }
}
