import Password from '../viewmodel/PasswordModel'
import { ArcList, ArcListItem } from '@kit.ArkUI';
import RandomNumberComponent from '../view/SecureRandomMock'
import { passwordViewModel } from '../viewmodel/PasswordViewModel';

@ComponentV2
export default struct PasswordList {
  aboutToAppear() {
    passwordViewModel.fetchPasswords();
  }

  build() {
    Column() {
      ArcList() {
        Repeat(passwordViewModel.passwords)
          .each((obj: RepeatItem<Password>) => {
            ArcListItem() {
              Column() {
                Title({ title: obj.item.account })
                RandomNumberComponent()
              }
              .width('100%')
            }
          })
          .key((item: Password) => `pwd_${item.id}`)
      }
      .width('100%')
      .height('100%')
    }
    .width('100%')
    .height('100%')
  }
}

@ComponentV2
struct Title {
  @Param title: string = '';
  @Consume('pathStack') pathStack: NavPathStack = new NavPathStack();

  build() {
    Text(this.title)
      .onClick(() => {
        this.pathStack.pushPathByName('AddPassword', null)
      })
      .fontSize($r('app.float.font_size_large'))
      .fontWeight(FontWeight.Bold)
      .margin({ top: $r('app.float.margin_medium'), bottom: $r('app.float.margin_small') })
  }
}
