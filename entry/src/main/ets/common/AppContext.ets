import common from '@ohos.app.ability.common';

class AppContextHolder {
  private static instance: AppContextHolder = new AppContextHolder();
  private context: common.UIAbilityContext | null = null;

  static getInstance(): AppContextHolder {
    return AppContextHolder.instance;
  }

  setContext(context: common.UIAbilityContext): void {
    this.context = context;
  }

  getContext(): common.UIAbilityContext | null {
    return this.context;
  }
}

export const AppContext = AppContextHolder.getInstance();
