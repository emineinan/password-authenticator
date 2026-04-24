import { Passwords } from './Passwords'

@ComponentV2
export struct AddPassword {
  @Consume('pathStack') pathStack: NavPathStack = new NavPathStack();

  build() {
    NavDestination() {
      Column() {
        AddPasswordComponent()
      }
    }
    .hideTitleBar(true)
  }
}

import AddPasswordComponent from '../view/AddPasswordComponent'
