import { ForgotPasswordComponent } from '../view/ForgotPasswordComponent'

@Component
export struct ForgotPassword {
  @Consume('pathStack') pathStack: NavPathStack;

  build() {
    NavDestination() {
      ForgotPasswordComponent()
    }
    .hideTitleBar(true)
    .hideBackButton(true)
  }
}
