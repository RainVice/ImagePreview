import { ImagePreviewOption } from '../common/ExportModel';
import { ImagePreviewState } from './ImagePreviewState';

/**
 * 日期：2025/6/7
 */
export class ImagePreviewViewModel {
  private readonly state: ImagePreviewState
  private readonly option: ImagePreviewOption
  private readonly uiContext: UIContext

  constructor(state: ImagePreviewState, option: ImagePreviewOption, context: UIContext) {
    this.state = state;
    this.option = option;
    this.uiContext = context;
  }

  public onDoubleClick = (event: GestureEvent) => {
    this.onGestureStart()
    const state = this.state;
    const finger = event.fingerList[0];
    this.state.centerX = 1 - this.evaluateCenterX(finger.localX);
    this.state.centerY = 1 - this.evaluateCenterY(finger.localY);
    if (state.scale != this.option.minScale) {
      this.reset(true)
    }
    else {
      this.onScale(state.scale, state.offsetX, state.offsetY, true)
      state.scaleAnim = this.option.doubleClickDefaultScale;
    }
  }
  public onPinchStart = (event: GestureEvent) => {
    this.onGestureStart()
    this.state.centerX = 1 - this.evaluateCenterX(event.pinchCenterX);
    this.state.centerY = 1 - this.evaluateCenterY(event.pinchCenterY);
  }
  public onPinchUpdate = (event: GestureEvent) => {
    this.onScale(event.scale, event.offsetX, event.offsetY);
  }
  public onPinchEnd = (event: GestureEvent) => {
    this.optimizeScale(true)
  }
  public onPanStart = (event: GestureEvent) => {
    this.onGestureStart()
  }
  public onPanUpdate = (event: GestureEvent) => {
    this.onScale(event.scale, event.offsetX, event.offsetY);
  }
  public onPanEnd = (event: GestureEvent) => {
    const state = this.state;
    state.offsetXAnim = this.getLegalOffsetX(state.offsetX + this.uiContext.px2vp(event.velocityX));
    state.offsetYAnim = this.getLegalOffsetY(state.offsetY + this.uiContext.px2vp(event.velocityY));
  }

  /**
   * 计算当前图片的X轴偏移量、Y轴偏移量以及当前图片的缩放比例值
   * @param scale
   * @param offX
   * @param offY
   */
  private onScale(scale: number, offX: number, offY: number, needAnim = false) {
    const state = this.state;
    const option = this.option;
    const maxScale = option.maxScale;
    const minScale = option.minScale;
    const tmpScale = Math.min(Math.max(state.lastScale * scale, minScale), maxScale);
    const tmpOffsetX = this.getLegalOffsetX((state.lastOffsetX + offX) +
      (0.5 - state.centerX) * state.imageWidth * (1 - scale) * state.lastScale)
    const tmpOffsetY = this.getLegalOffsetY((state.lastOffsetY + offY)
      + (0.5 - state.centerY) * state.imageHeight * (1 - scale) * state.lastScale)
    if (needAnim) {
      state.scaleAnim = tmpScale
      if (state.scale <= maxScale) {
        state.offsetYAnim = tmpOffsetY
        state.offsetXAnim = tmpOffsetX
      }
    }
    else {
      state.scale = tmpScale
      if (state.scale <= maxScale) {
        state.offsetY = tmpOffsetY
        state.offsetX = tmpOffsetX
      }
    }

  }

  /**
   * 手势结束事件
   */
  private onGestureStart() {
    const state = this.state;
    state.animUtil.stop()
    state.lastScale = state.scale;
    state.lastOffsetX = state.offsetX;
    state.lastOffsetY = state.offsetY;
  }

  /**
   * 计算当前缩放中心相对于图片的百分比位置
   */
  private evaluateCenterX(fingerX: number): number {
    const state = this.state;
    let imgDisplayWidth = state.imageWidth * state.scale;
    let imgX = (state.previewWidth - imgDisplayWidth) / 2 + state.lastOffsetX;
    return Math.max((fingerX - imgX) / imgDisplayWidth, 0);
  }

  /**
   * 计算当前缩放中心相对于图片的百分比位置
   */
  private evaluateCenterY(fingerY: number): number {
    const state = this.state;
    let imgDisplayHeight = state.imageHeight * state.scale;
    let imgY = (state.previewHeight - imgDisplayHeight) / 2 + state.lastOffsetY;
    return Math.max((fingerY - imgY) / imgDisplayHeight, 0);
  }

  /**
   * 获取合法位移X
   */
  private getLegalOffsetX(offsetX: number): number {
    const state = this.state;
    return Math.max(Math.min(offsetX, state.maxOffsetX), state.minOffsetX);
  }

  /**
   * 获取合法位移Y
   */
  private getLegalOffsetY(offsetY: number): number {
    const state = this.state;
    return Math.max(Math.min(offsetY, state.maxOffsetY), state.minOffsetY);
  }

  /**
   * 优化缩放
   */
  private optimizeScale(needAnim: boolean = false): void {
    const state = this.state;
    const option = this.option;
    const tmp = Math.min(Math.max(state.scale, option.minScale), option.maxScale);
    if (needAnim) {
      state.scaleAnim = tmp;
    }
    else {
      state.scale = tmp
    }
  }


  /**
   * 重置
   */
  private reset(needAnim: boolean = false): void {
    const state = this.state;
    if (needAnim) {
      state.scaleAnim = 1;
    }
    else {
      state.scale = 1;
    }
    state.lastScale = 1;
    state.centerX = 0.5;
    state.centerY = 0.5;
    this.offsetReset(needAnim)
  }

  /**
   * 偏移重置
   */
  private offsetReset(needAnim: boolean = false): void {
    const state = this.state;
    if (needAnim) {
      state.offsetXAnim = 0;
      state.offsetYAnim = 0;
    }
    else {
      state.offsetX = 0;
      state.offsetY = 0;
    }
    state.lastOffsetX = 0;
    state.lastOffsetY = 0;
  }

}


