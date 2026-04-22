import FormExtensionAbility from '@ohos.app.form.FormExtensionAbility';
import formBindingData from '@ohos.app.form.formBindingData';
import Want from '@ohos.app.ability.Want';
import { AppState } from '../store/AppState';

export default class EntryFormAbility extends FormExtensionAbility {
  onAddForm(want: Want): formBindingData.FormBindingData {
    const data = {
      title: AppState.currentSong?.title ?? 'HarmonyBeats',
      artist: AppState.currentSong?.artist ?? 'Tap to play',
      coverUri: AppState.currentSong?.albumArtUri ?? '',
      isPlaying: AppState.isPlaying
    };
    return formBindingData.createFormBindingData(data);
  }

  onCastToNormalForm(): void {
  }

  onUpdateForm(): void {
  }

  onRemoveForm(): void {
  }
}
