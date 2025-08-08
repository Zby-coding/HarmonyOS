@CustomDialog
export struct ChildDialog {
  @Link data: string;
  customDialogController: CustomDialogController

  build() {
    Column() {
      TextInput({ placeholder: '输入内容' })
        .onChange(val => this.data = val)
      Button('关闭').onClick(() => {
        // 关闭时自动更新父弹窗数据
      })
    }
  }
}