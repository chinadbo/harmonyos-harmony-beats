import { EqualizerService } from '../service/EqualizerService';
import { ArrayDataSource } from '../common/ArrayDataSource';

@ComponentV2
export struct EqualizerPanel {
  private readonly service: EqualizerService = EqualizerService.getInstance();

  build() {
    Column({ space: 12 }) {
      Text('均衡器预设')
        .fontSize(18)
        .fontWeight(FontWeight.Bold)
        .fontColor($r('app.color.app_text_primary'));

      Flex({ wrap: FlexWrap.Wrap, justifyContent: FlexAlign.Start, alignItems: ItemAlign.Start }) {
        LazyForEach(new ArrayDataSource<string>(this.service.getPresets()), (preset: string) => {
          Button(preset)
            .margin({ right: 10, bottom: 10 })
            .backgroundColor(this.service.getSelectedPreset() === preset ? $r('app.color.app_primary') : $r('app.color.app_surface'))
            .fontColor(Color.White)
            .onClick(async () => {
              await this.service.applyPreset(preset);
            });
        });
      }
    }
    .width('100%')
    .padding(16)
    .borderRadius(24)
    .backgroundColor($r('app.color.app_surface'));
  }
}
