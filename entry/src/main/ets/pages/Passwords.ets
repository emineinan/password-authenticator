import PasswordList from '../view/PasswordList'

@ComponentV2
export struct Passwords {
  @Consume('pathStack') pathStack: NavPathStack = new NavPathStack();

  build() {
    NavDestination() {
      Column() {
        PasswordList()
      }
    }
    .hideTitleBar(true)
  }
}
