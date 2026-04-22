import UIAbility from '@ohos.app.ability.UIAbility';
import window from '@ohos.window';
import { AVSessionService } from '../service/AVSessionService';
import { DatabaseHelper } from '../database/DatabaseHelper';
import { AppContext } from '../common/AppContext';

export default class EntryAbility extends UIAbility {
  async onCreate(): Promise<void> {
    try {
      AppContext.setContext(this.context);
      await DatabaseHelper.getInstance().init(this.context);
      await AVSessionService.getInstance().init(this.context);
    } catch (error) {
      console.error(`EntryAbility onCreate failed: ${JSON.stringify(error)}`);
    }
  }

  async onWindowStageCreate(windowStage: window.WindowStage): Promise<void> {
    try {
      await windowStage.loadContent('pages/MainPage');
    } catch (error) {
      console.error(`load MainPage failed: ${JSON.stringify(error)}`);
    }
  }

  onDestroy(): void {
  }

  onWindowStageDestroy(): void {
  }
}
