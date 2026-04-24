import Password from '../viewmodel/PasswordModel'
import { router } from '@kit.ArkUI'
import { PasswordManager } from '../viewmodel/PasswordManager'

@Component
export default struct PasswordStack {
  @State newApp: string = ''
  @Consume('pathStack') pathStack: NavPathStack;

  pushPassword() {
    if (this.newApp.trim() !== '') {
      const newPwd = new Password(this.newApp.trim())
      PasswordManager.instance().inputList.push(newPwd)
      this.newApp = ''
    }
  }

  removePassword() {
    if (this.newApp.trim() !== '') {
      const index = PasswordManager.instance().inputList.findIndex(p => p.account === this.newApp.trim());
      if (index !== -1) {
        PasswordManager.instance().inputList.splice(index, 1);
      }
      this.newApp = ''
    } else if (PasswordManager.instance().inputList.length > 0) {
      PasswordManager.instance().inputList.pop()
    }
  }

  build() {
    Column() {
      TextInput({ placeholder: $r('app.string.enter_account'), text: this.newApp })
        .margin($r('app.float.add_input_margin'))
        .onChange((val: string) => this.newApp = val)
      Button($r('app.string.add_button'))
        .margin({ bottom: $r('app.float.add_btn_margin_bottom') })
        .backgroundColor($r('app.color.primary_red'))
        .onClick(() => {
          this.pushPassword()
          this.pathStack.pop()
        })
      Button($r('app.string.remove_button'))
        .backgroundColor($r('app.color.primary_red'))
        .onClick(() => {
          this.removePassword()
          this.pathStack.pop()
        })
    }
    .padding($r('app.float.component_padding'))
  }
}
