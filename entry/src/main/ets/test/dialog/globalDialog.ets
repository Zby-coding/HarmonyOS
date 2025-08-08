import { promptAction } from '@kit.ArkUI';

// todo CustomDialogController优势点在于UI页面解耦，支持动态刷新。
class MyDialog<T> {
  ctx: UIContext | null = null
  option?: promptAction.BaseDialogOptions | null = null
  contentNode: ComponentContent<T> | null = null

  setContentNode(node: ComponentContent<T>) {
    this.contentNode = node; //todo 弹窗内容
  }

  //todo 传入UI上下文
  setContext(ctx: UIContext) {
    this.ctx = ctx
  }

  //todo 设置弹窗参数
  setOption(option: promptAction.BaseDialogOptions) {
    this.option = option
  }

  //todo 打开弹窗
  // ComponentContent表示组件内容的实体封装，其对象支持在非UI组件中创建与传递，
  // 便于开发者对弹窗类组件进行解耦封装。
  // 其底层使用了BuilderNode，具体使用规格参考BuilderNode。//节点内部创建 不挂在显示在组件树上

  //支持动态创建和刷新！！！！
  openDialog() {
    if (!this.ctx) {
      return
    }

    const pro = this.ctx.getPromptAction()

    pro.openCustomDialog(this.contentNode)
  }

  //todo 关闭弹窗
  closeDialog() {
    if (!this.ctx) {
      return
    }

    const pro = this.ctx.getPromptAction()

    pro.closeCustomDialog(this.contentNode)
  }
}

export const MyDialogInstance = new MyDialog<object>() // todo 单例