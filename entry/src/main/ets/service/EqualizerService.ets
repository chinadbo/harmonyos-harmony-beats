@ObservedV2
class EqualizerState {
  @Trace selectedPreset: string = 'Normal';
  @Trace presets: string[] = ['Normal', 'Pop', 'Classical', 'Rock', 'Vocal'];
}

export class EqualizerService {
  private static instance: EqualizerService = new EqualizerService();
  readonly state: EqualizerState = new EqualizerState();

  static getInstance(): EqualizerService {
    return EqualizerService.instance;
  }

  getPresets(): string[] {
    return this.state.presets;
  }

  getSelectedPreset(): string {
    return this.state.selectedPreset;
  }

  async applyPreset(preset: string): Promise<void> {
    try {
      if (this.state.presets.includes(preset)) {
        this.state.selectedPreset = preset;
      }
    } catch (error) {
      console.error(`applyPreset failed: ${JSON.stringify(error)}`);
    }
  }
}
