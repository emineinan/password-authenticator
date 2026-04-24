import Input from '../viewmodel/PasswordModel'
import { ArcList, ArcListItem, ArcListAttribute, router } from '@kit.ArkUI';
import RandomNumberComponent from '../view/SecureRandomMock'
import { PasswordManager } from '../viewmodel/PasswordManager';

@Component
export default struct PasswordList {
  @Consume('pathStack') pathStack: NavPathStack;

  build() {
    Flex({ direction: FlexDirection.Column, alignItems: ItemAlign.Center }) {
      Button($r('app.string.profile_title'))
        .fontSize($r('app.float.hint_font_size'))
        .backgroundColor($r('app.color.primary_black'))
        .margin({ top: $r('app.float.common_margin') })
        .onClick(() => {
          this.pathStack.pushPathByName('Profile', null)
        })

      ArcList() {
        ForEach(PasswordManager.instance().inputList, (inp: Input) => {
          ArcListItem() {
            Column() {
              Title({ title: inp.account })

              RandomNumberComponent()
            }
          }
        }, (inp: Input) => JSON.stringify(inp))
      }.width($r('app.float.list_size'))
      .layoutWeight(1)
    }.width($r('app.float.watch_size'))
    .height($r('app.float.watch_size'))
  }
}

@Component
struct Title {
  @Prop title: string;
  @Consume('pathStack') pathStack: NavPathStack;

  build() {
      Text(this.title)
        .onClick(() => {
          this.pathStack.pushPathByName('AddPassword', null)
        })
        .fontSize($r('app.float.title_font_size'))
        .fontWeight(FontWeight.Bold)
        .fontStyle(FontStyle.Italic)
        .margin({ top: $r('app.float.common_margin') })
  }
}
