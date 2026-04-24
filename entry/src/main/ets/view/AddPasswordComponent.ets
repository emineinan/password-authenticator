import { passwordViewModel } from '../viewmodel/PasswordViewModel'

@ComponentV2
export default struct PasswordStack {
  @Local newApp: string = ''
  @Consume('pathStack') pathStack: NavPathStack = new NavPathStack();

  async pushPassword() {
    if (this.newApp.trim() !== '') {
      await passwordViewModel.addPassword(this.newApp.trim())
      this.newApp = ''
    }
  }

  async popPassword() {
    await passwordViewModel.removeLastPassword();
  }

  build() {
    Column() {
      TextInput({ placeholder: $r('app.string.enter_account'), text: this.newApp })
        .width('90%')
        .margin($r('app.float.margin_medium'))
        .onChange((val: string) => this.newApp = val)

      Button($r('app.string.add'), { type: ButtonType.Capsule })
        .width('80%')
        .margin({ bottom: $r('app.float.margin_medium') })
        .backgroundColor($r('app.color.primary_red'))
        .onClick(async () => {
          await this.pushPassword()
          this.pathStack.pop()
        })

      Button($r('app.string.remove'), { type: ButtonType.Capsule })
        .width('80%')
        .backgroundColor($r('app.color.primary_red'))
        .onClick(async () => {
          await this.popPassword()
          this.pathStack.pop()
        })
    }
    .width('100%')
    .padding($r('app.float.page_padding'))
  }
}
