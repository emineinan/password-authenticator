import { ProfileComponent } from '../view/ProfileComponent'

@Component
export struct Profile {
  @Consume('pathStack') pathStack: NavPathStack;

  build() {
    NavDestination() {
      ProfileComponent()
    }
    .hideTitleBar(true)
    .hideBackButton(true)
  }
}
