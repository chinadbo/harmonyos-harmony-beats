export class TimeUtils {
  static formatDuration(ms: number): string {
    const safeValue: number = Math.max(0, Math.floor(ms / 1000));
    const minutes: number = Math.floor(safeValue / 60);
    const seconds: number = safeValue % 60;
    return `${minutes}:${seconds.toString().padStart(2, '0')}`;
  }
}
