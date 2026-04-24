@Component
export struct ProfileComponent {
  @Consume('pathStack') pathStack: NavPathStack;

  build() {
    Column() {
      Text($r('app.string.profile_title'))
        .fontSize($r('app.float.title_font_size'))
        .fontWeight(FontWeight.Bold)
        .margin({ bottom: $r('app.float.common_margin') })

      Column() {
        Text($r('app.string.account_info'))
          .fontSize($r('app.float.label_font_size'))
          .fontWeight(FontWeight.Bold)
        Text('user@example.com')
          .fontSize($r('app.float.hint_font_size'))
      }
      .margin({ bottom: $r('app.float.common_margin') })
      .alignItems(HorizontalAlign.Start)
      .width('100%')

      Column() {
        Text($r('app.string.pet_status'))
          .fontSize($r('app.float.label_font_size'))
          .fontWeight(FontWeight.Bold)
        Text($r('app.string.pet_happy'))
          .fontSize($r('app.float.hint_font_size'))
          .fontColor(Color.Green)
      }
      .margin({ bottom: $r('app.float.common_margin') })
      .alignItems(HorizontalAlign.Start)
      .width('100%')

      Button($r('app.string.back_button'))
        .width($r('app.float.login_btn_width'))
        .backgroundColor($r('app.color.primary_black'))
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
