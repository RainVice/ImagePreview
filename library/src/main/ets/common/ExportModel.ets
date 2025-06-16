/**
 * 日期：2025/6/7
 */

export class ImagePreviewOption {
  /**
   * 双击缩放比例
   */
  private _doubleClickDefaultScale: number = 2;

  public get doubleClickDefaultScale(): number { return this._doubleClickDefaultScale; }

  /**
   * 最大缩放比例
   * @returns
   */
  private _maxScale: number = 4;

  public get maxScale(): number { return this._maxScale; }

  /**
   * 最小缩放比例
   * @returns
   */
  private _minScale: number = 1;

  public get minScale(): number {
    return this._minScale
  }

  public setDoubleClickDefaultScale(value: number): ImagePreviewOption {
    this._doubleClickDefaultScale = value;
    return this;
  }

  public setMaxScale(value: number): ImagePreviewOption {
    this._maxScale = value;
    return this;
  }

  public setMinScale(value: number): ImagePreviewOption {
    this._minScale = value;
    return this;
  }
}