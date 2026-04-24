import { PromptAction } from '@kit.ArkUI';
import { AddPassword } from './AddPassword';
import { Passwords } from './Passwords';
import { SecurityPet } from '../view/SecurityPet';

@Entry
@ComponentV2
struct Index {
  private uiContext: UIContext = this.getUIContext()
  private promptAction: PromptAction = this.uiContext.getPromptAction()
  @Local email: string = '';
  @Local input: string = ''
  private correctEmail: string = '';
  private correctInput: string = '';
  @Provider('pathStack') pathStack: NavPathStack = new NavPathStack()

  @Builder
  PageMap(name: string) {
    if (name === 'AddPassword') {
      AddPassword()
    } else if (name === 'Passwords') {
      Passwords()
    }
  }

  build() {
    Navigation(this.pathStack) {
      Scroll() {
        Column() {
          SecurityPet()

          Text($r('app.string.welcome'))
            .fontSize($r('app.float.font_size_large'))
            .fontWeight(FontWeight.Bolder)
            .margin({ bottom: $r('app.float.margin_medium') })

          TextInput({ placeholder: $r('app.string.email_placeholder') })
            .width('90%')
            .type(InputType.Email)
            .onChange((email) => {
              this.email = email
            })

          TextInput({ placeholder: $r('app.string.password_placeholder') })
            .width('90%')
            .margin({ top: $r('app.float.margin_medium') })
            .onChange((inputP) => {
              this.input = inputP
            })
            .type(InputType.Password)

          Text($r('app.string.forgot_password'))
            .margin($r('app.float.margin_medium'))
            .fontSize($r('app.float.font_size_small'))
            .fontWeight(FontWeight.Bold)
            .decoration({
              type: TextDecorationType.Underline,
              color: Color.Black
            })

          Button({ type: ButtonType.Capsule, stateEffect: true }) {
            Text($r('app.string.login'))
              .fontColor($r('app.color.background_white'))
              .fontWeight(FontWeight.Bold)
          }
          .width('80%')
          .height($r('app.float.button_height'))
          .backgroundColor($r('app.color.primary_black'))
          .margin({ top: $r('app.float.margin_medium'), bottom: $r('app.float.margin_large') })
          .onClick(() => {
            this.handleLogin()
          })
        }
        .width('100%')
        .alignItems(HorizontalAlign.Center)
      }
    }
    .mode(NavigationMode.Stack)
    .hideTitleBar(true)
    .navDestination(this.PageMap)
  }

  handleLogin() {
    if (this.email === this.correctEmail && this.input === this.correctInput) {
      this.promptAction.showToast({
        message: $r('app.string.welcome'),
        duration: 2000
      });
      this.pathStack.pushPathByName('Passwords', null)
    } else {
      this.promptAction.showToast({
        message: $r('app.string.invalid_credentials'),
        duration: 2000
      });
    }
  }
}
