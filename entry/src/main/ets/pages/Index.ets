import { router, PromptAction } from '@kit.ArkUI';
import { BusinessError } from '@kit.BasicServicesKit'
import { AddPassword } from './AddPassword';
import { Passwords } from './Passwords';
import { ForgotPassword } from './ForgotPassword';
import { Profile } from './Profile';

@Entry
@Component
struct Index {
  private uiContext: UIContext = this.getUIContext()
  private promptAction: PromptAction = this.uiContext.getPromptAction()
  @State email: string = '';
  @State input: string = ''
  private correctEmail: string = '';
  private correctInput: string = '';
  @Provide('pathStack') pathStack: NavPathStack = new NavPathStack()

  @Builder
  PageMap(name: string) {
    if (name === 'AddPassword') {
      AddPassword()
    } else if (name === 'Passwords') {
      Passwords()
    } else if (name === 'ForgotPassword') {
      ForgotPassword()
    } else if (name === 'Profile') {
      Profile()
    }
  }

  build() {
    Navigation(this.pathStack) {
      Flex({ wrap: FlexWrap.Wrap, alignItems: ItemAlign.Center, justifyContent: FlexAlign.SpaceEvenly }) {

        Text($r('app.string.welcome'))
          .width($r('app.float.welcome_width'))
          .textAlign(TextAlign.Start)
          .fontWeight(FontWeight.Bolder)

        TextInput({ placeholder: $r('app.string.email_placeholder') })
          .width($r('app.float.input_width'))
          .margin($r('app.float.common_margin'))
          .type(InputType.Email)
          .onChange((email) => {
            this.email = email
          })

        TextInput({ placeholder: $r('app.string.password_placeholder') })
          .width($r('app.float.input_width'))
          .onChange((inputP) => {
            this.input = inputP
          })
          .type(InputType.Password)
        Text($r('app.string.forgot_password'))
          .margin($r('app.float.common_margin'))
          .fontWeight(FontWeight.Bold)
          .decoration({
            type: TextDecorationType.Underline,
            color: $r('app.color.primary_black')
          })
          .onClick(() => {
            this.pathStack.pushPathByName('ForgotPassword', null)
          })
        Button({ type: ButtonType.Normal, stateEffect: true }) {
          Text($r('app.string.login_button'))
            .textAlign(TextAlign.Start)
            .fontStyle(FontStyle.Normal)
            .fontWeight(FontWeight.Bold)
            .fontColor($r('app.color.start_window_background'))
        }
        .width($r('app.float.login_btn_width'))
        .height($r('app.float.login_btn_height'))
        .backgroundColor($r('app.color.primary_black'))
        .onClick(() => {
          try {
            this.checkCredentials(this.email === this.correctEmail && this.input === this.correctInput)

          } catch (error) {
            let message = (error as BusinessError).message
            let code = (error as BusinessError).code
          }
          ;
        })
      }.margin({ top: $r('app.float.page_margin_top') })
    }
    .mode(NavigationMode.Stack)
    .hideTitleBar(true)
    .hideBackButton(true)
    .navDestination(this.PageMap)
  }

  checkCredentials(isValid: boolean) {
    if (isValid) {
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