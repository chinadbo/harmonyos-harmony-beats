import promptAction from '@ohos.promptAction';
import { MediaScanService } from '../service/MediaScanService';
import { EqualizerPanel } from '../components/EqualizerPanel';
import { AppContext } from '../common/AppContext';

@Entry
@ComponentV2
export struct SettingsPage {
  private readonly scanService: MediaScanService = MediaScanService.getInstance();

  private async scanMedia(): Promise<void> {
    try {
      const context = AppContext.getContext();
      if (!context) {
        return;
      }
      await this.scanService.scan(context);
      promptAction.showToast({ message: $r('app.string.scan_success') });
    } catch (error) {
      console.error(`SettingsPage scanMedia failed: ${JSON.stringify(error)}`);
      promptAction.showToast({ message: $r('app.string.scan_failed') });
    }
  }

  build() {
    Scroll() {
      Column({ space: 16 }) {
        Text($r('app.string.settings_title'))
          .fontSize(28)
          .fontWeight(FontWeight.Bold)
          .fontColor($r('app.color.app_text_primary'));

        Button($r('app.string.scan_media'))
          .width('100%')
          .height(52)
          .backgroundColor($r('app.color.app_primary'))
          .fontColor(Color.White)
          .onClick(async () => {
            await this.scanMedia();
          });

        EqualizerPanel();

        Column({ space: 8 }) {
          Text($r('app.string.theme'))
            .fontSize(18)
            .fontWeight(FontWeight.Medium)
            .fontColor($r('app.color.app_text_primary'));
          Text('深色主题已启用：背景 #1A1A2E，主色 #E94560')
            .fontSize(14)
            .fontColor($r('app.color.app_text_secondary'));
        }
        .width('100%')
        .padding(16)
        .borderRadius(24)
        .backgroundColor($r('app.color.app_surface'));

        Column({ space: 8 }) {
          Text($r('app.string.about'))
            .fontSize(18)
            .fontWeight(FontWeight.Medium)
            .fontColor($r('app.color.app_text_primary'));
          Text($r('app.string.about_content'))
            .fontSize(14)
            .fontColor($r('app.color.app_text_secondary'));
        }
        .width('100%')
        .padding(16)
        .borderRadius(24)
        .backgroundColor($r('app.color.app_surface'));
      }
      .width('100%')
      .padding(16);
    }
    .width('100%')
    .height('100%')
    .backgroundColor($r('app.color.app_background'));
  }
}
