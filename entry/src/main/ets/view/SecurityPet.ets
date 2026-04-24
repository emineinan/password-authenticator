import { petViewModel } from '../viewmodel/PetViewModel';

@ComponentV2
export struct SecurityPet {
  @Param isVisible: boolean = true;

  aboutToAppear() {
    petViewModel.fetchPetStatus();
  }

  build() {
    Column() {
      // Simple visual representation of the pet
      Stack() {
        Circle({ width: $r('app.float.pet_circle_size'), height: $r('app.float.pet_circle_size') })
          .fill($r('app.color.primary_red'))
          .opacity(0.2)
        Text(this.getPetEmoji())
          .fontSize($r('app.float.pet_emoji_size'))
      }
      .onClick(() => {
        this.interact();
      })

      Text(this.getPetStatusText())
        .fontSize($r('app.float.font_size_medium'))
        .fontColor($r('app.color.primary_black'))
        .margin({ top: $r('app.float.margin_small') })
    }
    .width('100%')
    .padding($r('app.float.page_padding'))
  }

  getPetEmoji(): string {
    switch (petViewModel.pet.status) {
      case 'Happy': return '😊';
      case 'Hungry': return '😋';
      case 'Sleeping': return '😴';
      default: return '😐';
    }
  }

  getPetStatusText(): Resource {
    switch (petViewModel.pet.status) {
      case 'Happy': return $r('app.string.pet_status_happy');
      case 'Hungry': return $r('app.string.pet_status_hungry');
      case 'Sleeping': return $r('app.string.pet_status_sleeping');
      default: return $r('app.string.pet_status_happy');
    }
  }

  interact() {
    const statuses = ['Happy', 'Hungry', 'Sleeping'];
    const nextStatus = statuses[(statuses.indexOf(petViewModel.pet.status) + 1) % statuses.length];
    petViewModel.updatePetStatus(nextStatus);
  }
}
