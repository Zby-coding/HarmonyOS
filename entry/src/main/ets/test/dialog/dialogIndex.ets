import { MyDialogInstance } from './globalDialog'
import { ComponentContent } from '@kit.ArkUI'

interface IParam {
  msg: string
}

@Entry
@Component
struct Index {
  @State param: IParam = {
    msg: "UI组件传来的内容"
  }
  com: ComponentContent<object> | null = null

  aboutToAppear(): void {
    MyDialogInstance.setContext(this.getUIContext())
    this.com = new ComponentContent(this.getUIContext(), wrapBuilder(xxx), this.param)
    MyDialogInstance.setContentNode(this.com) // 设置弹窗内容

  }

  build() {
    Column() {

      Button('打开弹窗').onClick(() => {
        MyDialogInstance.openDialog()
        setInterval(() => {
          this.param.msg = this.param.msg + "!!!"
          this.com?.update({ msg: this.param.msg } as IParam) // 更新弹窗内容
        }, 2000)
      })
      Button('关闭').onClick(() => {
        MyDialogInstance.closeDialog()
      })
    }
  }
}

@Builder
function xxx(msg: IParam) {
  Column() {
    Text(msg.msg).fontSize(30)

    Button('关闭').onClick(() => {
      MyDialogInstance.closeDialog()
    })
  }.width(300).height(300).backgroundColor(Color.Pink)

}