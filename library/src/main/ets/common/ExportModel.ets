/**
 * 日期：2025/6/7
 */

export class ImagePreviewConfig {
  /**
   * 双击缩放比例
   */
  private _doubleClickDefaultScale: number = 2;
  /**
   * 最大缩放比例
   * @returns
   */
  private _maxScale: number = 4;
  /**
   * 最小缩放比例
   * @returns
   */
  private _minScale: number = 1;
  /**
   * 长按事件
   */
  private _onLongPress?: Callback<GestureEvent>
  /**
   * 单击事件
   */
  private _onClick?: Callback<GestureEvent> | undefined;
  /**
   * 指示器样式
   */
  private _indicatorStyle?: DotIndicator | DigitIndicator | undefined;
  /**
   * 指示器数量
   */
  private _indicatorCount: number = 2;
  /**
   * 初始位置
   */
  private _initialIndex: number = 0;
  /**
   * 列表滚动器，私有
   */
  private _listScroller: ListScroller | undefined;
  /**
   * 滚动监听
   */
  private _onScrollIndex?: (start: number, end: number, center: number) => void;

  public get onScrollIndex(): ((start: number, end: number, center: number) => void) | undefined {
    return this._onScrollIndex;
  }

  public set listScroller(value: ListScroller | undefined) {
    this._listScroller = value;
  }

  public get initialIndex(): number {
    return this._initialIndex;
  }

  public get indicatorCount(): number {
    return this._indicatorCount;
  }

  public get indicatorStyle(): DotIndicator | DigitIndicator | undefined {
    return this._indicatorStyle;
  }

  public get onClick(): Callback<GestureEvent> | undefined {
    return this._onClick;
  }

  public get onLongPress(): Callback<GestureEvent> | undefined {
    return this._onLongPress;
  }

  public get doubleClickDefaultScale(): number { return this._doubleClickDefaultScale; }

  public get maxScale(): number { return this._maxScale; }

  public get minScale(): number {
    return this._minScale
  }

  public setDoubleClickDefaultScale(value: number): ImagePreviewConfig {
    this._doubleClickDefaultScale = value;
    return this;
  }

  public setMaxScale(value: number): ImagePreviewConfig {
    this._maxScale = value;
    return this;
  }

  public setMinScale(value: number): ImagePreviewConfig {
    this._minScale = value;
    return this;
  }

  public setOnLongPress(value: Callback<GestureEvent>): ImagePreviewConfig {
    this._onLongPress = value;
    return this;
  }

  public setOnClick(value: Callback<GestureEvent>): ImagePreviewConfig {
    this._onClick = value;
    return this;
  }

  public setIndicatorStyle(value: DotIndicator | DigitIndicator): ImagePreviewConfig {
    this._indicatorStyle = value;
    return this;
  }

  public setIndicatorCount(value: number): ImagePreviewConfig {
    this._indicatorCount = value;
    return this;
  }

  public setInitialIndex(value: number): ImagePreviewConfig {
    this._initialIndex = value;
    return this;
  }

  public setOnScrollIndex(value: (start: number, end: number, center: number) => void): ImagePreviewConfig {
    this._onScrollIndex = value;
    return this;
  }

  /**
   * 下一页
   */
  public nextPage(): void {
    this._listScroller?.scrollPage({ next: true, animation: true })
  }

  /**
   * 上一页
   */
  public prevPage(): void {
    this._listScroller?.scrollPage({ next: false, animation: true })
  }


}