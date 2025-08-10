import { ImagePreviewConfig } from '../common/ExportModel';
import { ImagePreviewPosition, ImagePreviewState } from './ImagePreviewState';
import { Position } from '@kit.ArkUI';

/**
 * 日期：2025/6/7
 */
export class ImagePreviewViewModel {
  private readonly state: ImagePreviewState
  private readonly config: ImagePreviewConfig

  constructor(state: ImagePreviewState, config: ImagePreviewConfig) {
    this.state = state;
    this.config = config;
  }

  public onDoubleClick = (event: GestureEvent) => {
    const finger = this.getFinger(event)
    this.onGestureStart()
    if (this.state.scale === 1) {
      this.onScale({ x: finger.localX, y: finger.localY }, this.config.doubleClickDefaultScale)
    }
    else {
      this.reset()
    }
  }
  public onPinchStart = (event: GestureEvent) => {
    this.onGestureStart()
  }
  public onPinchUpdate = (event: GestureEvent) => {
    const center = new ImagePreviewPosition(event.pinchCenterX, event.pinchCenterY)
    this.onScale(center, this.state.lastScale * event.scale)
  }
  public onPinchEnd = (event: GestureEvent) => {
  }
  public onPanStart = (event: GestureEvent) => {
    this.onGestureStart()
  }
  public onPanUpdate = (event: GestureEvent) => {
  }
  public onPanEnd = (event: GestureEvent) => {
  }
  public onLongPress = (event: GestureEvent) => {
  }
  public onClick = (event: GestureEvent) => {
  }

  private getFinger(event: GestureEvent) {
    return event.fingerList[event.fingerList.length - 1]
  }

  /**
   * 手势开始事件
   */
  public onGestureStart() {
    const state = this.state;
    state.lastScale = state.scale;
    state.lastOffset = state.offset;
    state.lastCenter = state.center
    this.state.lastDistance = this.state.edgeDistance
  }


  public onScale(pos: Position, scale: number) {
    const state = this.state;
    const distance = state.lastDistance;
    const center = new ImagePreviewPosition(pos.x - distance.left, pos.y - distance.top).divide(state.lastScale)
    const offset = state.lastOffset.subtract(center.multiply(scale - state.lastScale))
    state.center = center
    state.offset = offset
    state.scale = scale
  }

  /**
   * 重置
   */
  public reset(): void {
    this.state.scale = 1;
    this.state.center = new ImagePreviewPosition();
    this.state.offset = new ImagePreviewPosition();
    this.state.lastScale = 1;
    this.state.lastOffset = new ImagePreviewPosition();
    this.state.lastCenter = new ImagePreviewPosition();
    this.state.lastDistance = {
      left: 0,
      top: 0,
      right: 0,
      bottom: 0
    }
  }
}


