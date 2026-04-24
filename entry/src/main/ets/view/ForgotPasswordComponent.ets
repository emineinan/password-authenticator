@Component
export struct ForgotPasswordComponent {
  @Consume('pathStack') pathStack: NavPathStack;
  @State email: string = '';

  build() {
    Column() {
      Text($r('app.string.forgot_password'))
        .fontSize($r('app.float.title_font_size'))
        .fontWeight(FontWeight.Bold)
        .margin({ bottom: $r('app.float.common_margin') })

      Text($r('app.string.reset_password_label'))
        .fontSize($r('app.float.label_font_size'))
        .margin({ bottom: $r('app.float.common_margin') })

      TextInput({ placeholder: $r('app.string.email_placeholder') })
        .width($r('app.float.input_width'))
        .margin({ bottom: $r('app.float.common_margin') })
        .onChange((val) => this.email = val)

      Button($r('app.string.reset_button'))
        .width($r('app.float.login_btn_width'))
        .backgroundColor($r('app.color.primary_black'))
        .margin({ bottom: $r('app.float.common_margin') })
        .onClick(() => {
          this.pathStack.pop()
        })

      Button($r('app.string.back_button'))
        .width($r('app.float.login_btn_width'))
        .backgroundColor($r('app.color.primary_grey'))
        .onClick(() => {
          this.pathStack.pop()
        })
    }
    .width('100%')
    .height('100%')
    .justifyContent(FlexAlign.Center)
    .padding($r('app.float.component_padding'))
  }
}
