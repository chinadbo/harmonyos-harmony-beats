import abilityAccessCtrl from '@ohos.abilityAccessCtrl';
import common from '@ohos.app.ability.common';

export class PermissionUtils {
  static async requestPermissions(context: common.UIAbilityContext, permissions: string[]): Promise<boolean> {
    try {
      const atManager: abilityAccessCtrl.AtManager = abilityAccessCtrl.createAtManager();
      const tokenId: number = context.applicationInfo.accessTokenId;
      const needsRequest: string[] = [];
      for (let index = 0; index < permissions.length; index++) {
        const permission: string = permissions[index];
        const grantStatus = await atManager.checkAccessToken(tokenId, permission);
        if (grantStatus !== abilityAccessCtrl.GrantStatus.PERMISSION_GRANTED) {
          needsRequest.push(permission);
        }
      }
      if (needsRequest.length === 0) {
        return true;
      }
      const result = await atManager.requestPermissionsFromUser(context, needsRequest);
      return result.authResults.every((item: number) => item === abilityAccessCtrl.GrantStatus.PERMISSION_GRANTED);
    } catch (error) {
      console.error(`requestPermissions failed: ${JSON.stringify(error)}`);
      return false;
    }
  }

  static async hasPermission(context: common.UIAbilityContext, permission: string): Promise<boolean> {
    try {
      const atManager: abilityAccessCtrl.AtManager = abilityAccessCtrl.createAtManager();
      const grantStatus = await atManager.checkAccessToken(context.applicationInfo.accessTokenId, permission);
      return grantStatus === abilityAccessCtrl.GrantStatus.PERMISSION_GRANTED;
    } catch (error) {
      console.error(`hasPermission failed: ${JSON.stringify(error)}`);
      return false;
    }
  }
}
