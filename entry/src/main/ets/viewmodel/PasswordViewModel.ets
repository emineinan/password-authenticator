import { DbHelper } from '../db/DbHelper';
import Password from './PasswordModel';
import { relationalStore } from '@kit.ArkData';

@ObservedV2
export class PasswordViewModel {
  @Trace passwords: Password[] = [];
  private dbHelper = DbHelper.getInstance();

  async fetchPasswords() {
    const store = this.dbHelper.getStore();
    if (!store) return;

    let predicates = new relationalStore.RdbPredicates('accounts');
    let resultSet = await store.query(predicates);
    this.passwords = [];
    while (resultSet.goToNextRow()) {
      const id = resultSet.getLong(resultSet.getColumnIndex('id'));
      const name = resultSet.getString(resultSet.getColumnIndex('name'));
      this.passwords.push(new Password(id, name));
    }
    resultSet.close();
  }

  async addPassword(name: string) {
    const store = this.dbHelper.getStore();
    if (!store) return;

    const valueBucket: relationalStore.ValuesBucket = {
      'name': name,
    };
    await store.insert('accounts', valueBucket);
    await this.fetchPasswords();
  }

  async removeLastPassword() {
    const store = this.dbHelper.getStore();
    if (!store) return;

    if (this.passwords.length > 0) {
      const lastId = this.passwords[this.passwords.length - 1].id;
      let predicates = new relationalStore.RdbPredicates('accounts');
      predicates.equalTo('id', lastId);
      await store.delete(predicates);
      await this.fetchPasswords();
    }
  }
}

export const passwordViewModel = new PasswordViewModel();
