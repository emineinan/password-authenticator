import { relationalStore } from '@kit.ArkData';
import { BusinessError } from '@kit.BasicServicesKit';
import { common } from '@kit.AbilityKit';

export class DbHelper {
  private static instance: DbHelper;
  private rdbStore: relationalStore.RdbStore | null = null;
  private readonly DB_NAME = 'Authenticator.db';
  private readonly ACCOUNT_TABLE = 'accounts';
  private readonly PET_TABLE = 'pet_status';

  private constructor() {}

  public static getInstance(): DbHelper {
    if (!DbHelper.instance) {
      DbHelper.instance = new DbHelper();
    }
    return DbHelper.instance;
  }

  public async init(context: common.Context): Promise<void> {
    const STORE_CONFIG: relationalStore.StoreConfig = {
      name: this.DB_NAME,
      securityLevel: relationalStore.SecurityLevel.S1
    };

    const SQL_CREATE_ACCOUNT = 'CREATE TABLE IF NOT EXISTS accounts (id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT NOT NULL)';
    const SQL_CREATE_PET = 'CREATE TABLE IF NOT EXISTS pet_status (id INTEGER PRIMARY KEY, status TEXT, last_interaction INTEGER)';

    try {
      this.rdbStore = await relationalStore.getRdbStore(context, STORE_CONFIG);
      await this.rdbStore.executeSql(SQL_CREATE_ACCOUNT);
      await this.rdbStore.executeSql(SQL_CREATE_PET);
      console.info('Database initialized successfully');
    } catch (err) {
      console.error(`Failed to initialize database: ${JSON.stringify(err)}`);
    }
  }

  public getStore(): relationalStore.RdbStore | null {
    return this.rdbStore;
  }
}
