import { common, Want } from '@kit.AbilityKit'
@Entry
@Component
struct Test {
  build() {
    Column() {
      Text('我是EntryAbility的入口')
        .fontSize(50)
        .fontWeight(700)
        .fontColor(Color.Black)
        .onClick(() => {
          let ctx = this.getUIContext().getHostContext() as common.UIAbilityContext
          const want: Want = {
            "bundleName": ctx.abilityInfo.bundleName,
            "abilityName": 'TestAbility',
            "moduleName": ctx.abilityInfo.moduleName,
            "parameters": {
              msg: 'hello testAbility,哥们要拉你'
            }
          }
          ctx.startAbility(want)
        })
    }
    .width('100%')
    .height('100%')
    .backgroundColor(Color.White)
  }
}
