import { DbHelper } from '../db/DbHelper';
import Pet from './PetModel';
import { relationalStore } from '@kit.ArkData';

@ObservedV2
export class PetViewModel {
  @Trace pet: Pet = new Pet();
  private dbHelper = DbHelper.getInstance();

  async fetchPetStatus() {
    const store = this.dbHelper.getStore();
    if (!store) return;

    let predicates = new relationalStore.RdbPredicates('pet_status');
    predicates.equalTo('id', 1);
    let resultSet = await store.query(predicates);
    if (resultSet.goToNextRow()) {
      const status = resultSet.getString(resultSet.getColumnIndex('status'));
      const lastInteraction = resultSet.getLong(resultSet.getColumnIndex('last_interaction'));
      this.pet = new Pet(status, lastInteraction);
    } else {
      // Initialize if not exists
      await this.updatePetStatus('Happy');
    }
    resultSet.close();
  }

  async updatePetStatus(status: string) {
    const store = this.dbHelper.getStore();
    if (!store) return;

    const valueBucket: relationalStore.ValuesBucket = {
      'id': 1,
      'status': status,
      'last_interaction': Date.now()
    };
    await store.insertWithConflictResolution('pet_status', valueBucket, relationalStore.ConflictResolution.ON_CONFLICT_REPLACE);
    this.pet = new Pet(status, Date.now());
  }
}

export const petViewModel = new PetViewModel();
