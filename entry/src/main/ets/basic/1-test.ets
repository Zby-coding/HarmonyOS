import UIAbility from '@ohos.app.ability.UIAbility';
import window from '@ohos.window';
import hilog from '@ohos.hilog';
import Want from '@ohos.app.ability.Want';
import { AbilityConstant } from '@kit.AbilityKit';

const TAG = 'MyAbilityLifecycle';
const DOMAIN = 0x0001;

export default class EntryAbility extends UIAbility {
  onCreate(want:Want, launchParam:AbilityConstant.LaunchParam) {
    hilog.info(DOMAIN, TAG, 'Ability onCreate()');
    // 应用初始化

  }

  onDestroy() {
    hilog.info(DOMAIN, TAG, 'Ability onDestroy()');
    // 清理资源
  }

  onWindowStageCreate(windowStage: window.WindowStage) {
    hilog.info(DOMAIN, TAG, 'Ability onWindowStageCreate()');
    // 加载UI页面
    windowStage.loadContent('pages/Index', (err, data) => {
      if (err.code) {
        hilog.error(DOMAIN, TAG, `Failed to load the content. Code: ${err.code}, message: ${err.message}`);
        return;
      }
      hilog.info(DOMAIN, TAG, 'Succeeded in loading the content.');
    });
  }

  onWindowStageDestroy() {
    hilog.info(DOMAIN, TAG, 'Ability onWindowStageDestroy()');
    // 释放UI资源
  }

  onForeground() {
    hilog.info(DOMAIN, TAG, 'Ability onForeground()');
    // 恢复前台操作，如开始动画
  }

  onBackground() {
    hilog.info(DOMAIN, TAG, 'Ability onBackground()');
    // 暂停前台操作，保存数据
  }
}