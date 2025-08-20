import { ImagePreviewGestureTag, ImagePreviewPosition, ImagePreviewState } from './ImagePreviewState';
import { Position } from '@kit.ArkUI';
import { PreviewDirection } from '../common/ExportModel';

/**
 * 日期：2025/6/7
 */
export class ImagePreviewViewModel {
  private readonly state: ImagePreviewState

  constructor(state: ImagePreviewState) {
    this.state = state;
  }

  public onDoubleClick(event: GestureEvent) {
    const finger = this.getFinger(event)
    this.onGestureStart()
    if (this.state.scale === 1) {
      this.onScale({ x: finger.localX, y: finger.localY }, this.state.doubleClickDefaultScale)
      this.optimize()
    }
    else {
      this.reset()
    }
  }

  public onPinchStart() {
    this.onGestureStart()
  }

  public onPinchUpdate(event: GestureEvent) {
    const center = new ImagePreviewPosition(event.pinchCenterX, event.pinchCenterY)
    this.onScale(center, this.state.lastScale * event.scale)
  }

  public onPinchEnd() {
    this.optimize()
  }

  public onPanStart() {
    this.onGestureStart()
  }

  public onPanUpdate(event: GestureEvent) {
    const state = this.state;
    const dOffset: Position = { x: event.offsetX, y: event.offsetY }
    if (state.direction === PreviewDirection.Both) {
      const previewSize = state.previewSize;
      const realImageSize = state.getRealImageSize(state.scale)
      // 计算拖动后的边界
      const edge = state.getEdgeDistance(undefined, state.lastOffset.add(dOffset))
      // 图片高度大于预览高度才允许垂直拖动
      if (realImageSize.height > previewSize.height) {
        // 防止向上拖动时露出空白区域
        if (edge.top > 0 && event.offsetY > 0) {
          dOffset.y -= edge.top
        }
        // 防止向下拖动时露出空白区域
        if (edge.bottom > 0 && event.offsetY < 0) {
          dOffset.y += edge.bottom
        }
      }
      else {
        dOffset.y = 0
      }
      // 图片宽度大于预览宽度才允许水平拖动
      if (realImageSize.width > previewSize.width) {
        // 防止向左拖动时露出空白区域
        if (edge.left > 0 && event.offsetX > 0) {
          dOffset.x -= edge.left
        }
        // 防止向右拖动时露出空白区域
        if (edge.right > 0 && event.offsetX < 0) {
          dOffset.x += edge.right
        }
      }
      else {
        dOffset.x = 0
      }
    }
    state.offset = state.lastOffset.add(dOffset)
  }

  public onPanEnd(event: GestureEvent) {
    const offset = new ImagePreviewPosition(event.velocityX, event.velocityY).divide(this.state.scale)
    this.state.offset = this.state.offset.add(offset)
    this.optimize()
  }

  public onLongPress(event: GestureEvent) {
    this.state.config?.onLongPress?.(event)
  }

  public onClick(event: GestureEvent) {
    this.state.config?.onClick?.(event)
  }

  public onGestureJudgeBegin(gestureInfo: GestureInfo, baseEvent: BaseGestureEvent) {
    if (gestureInfo.isSystemGesture) {
      return GestureJudgeResult.CONTINUE
    }
    const state = this.state;
    if (gestureInfo.tag === ImagePreviewGestureTag.Pan) {
      const event = baseEvent as PanGestureEvent
      const edge = state.getEdgeDistance()
      const isHorizontal = Math.abs(event.velocityX) > Math.abs(event.velocityY)
      if (isHorizontal && (state.direction & PreviewDirection.Horizontal)) {
        if (edge.left >= 0 && event.offsetX > 0) {
          return GestureJudgeResult.REJECT
        }
        // 防止向右拖动时露出空白区域
        if (edge.right >= 0 && event.offsetX < 0) {
          return GestureJudgeResult.REJECT
        }
      }
      if (!isHorizontal && (state.direction & PreviewDirection.Vertical)) {
        if (edge.top >= 0 && event.offsetY > 0) {
          return GestureJudgeResult.REJECT
        }
        if (edge.bottom >= 0 && event.offsetY < 0) {
          return GestureJudgeResult.REJECT
        }
      }
    }
    // 单击手势，没有设置点击事件时拦截
    else if (gestureInfo.tag === ImagePreviewGestureTag.SingleClick) {
      if (state.config?.onClick) {
        return GestureJudgeResult.CONTINUE
      }
      return GestureJudgeResult.REJECT
    }
    // 长按手势，没有设置长按事件时拦截
    else if (gestureInfo.tag === ImagePreviewGestureTag.LongPress) {
      if (state.config?.onLongPress) {
        return GestureJudgeResult.CONTINUE
      }
      return GestureJudgeResult.REJECT
    }
    return GestureJudgeResult.CONTINUE
  }

  private getFinger(event: GestureEvent) {
    return event.fingerList[event.fingerList.length - 1]
  }

  /**
   * 手势开始事件
   */
  private onGestureStart() {
    const state = this.state;
    state.lastScale = state.scale;
    state.lastOffset = state.offset;
    this.state.lastDistance = this.state.getEdgeDistance()
  }

  /**
   * 缩放
   * @param pos 手指在预览器上的坐标
   * @param scale 需要缩放的位置
   */
  private onScale(pos: Position, scale: number) {
    const state = this.state;
    const distance = state.lastDistance;
    const center = new ImagePreviewPosition(pos.x - distance.left, pos.y - distance.top).divide(state.lastScale)
    const offset = state.lastOffset.subtract(center.multiply(scale - state.lastScale))
    state.offset = offset
    state.scale = scale
    state.touchPosition = new ImagePreviewPosition(pos.x, pos.y)
  }

  /**
   * 优化位移缩放
   */
  private optimize(): void {
    const state = this.state;
    // 优化缩放
    const scale = Math.min(Math.max(state.scale, state.minScale), state.maxScale);
    if (state.scale !== scale) {
      // 缩放倍数有变化时才更新状态
      this.onScale(state.touchPosition, scale)
    }
    const edge = state.getEdgeDistance(scale);
    // 通过运算拷贝一份
    let currentOffset = state.offset.multiply(1)
    // 高度差
    const heightDifference = state.previewSize.height - state.getRealImageSize(scale).height;
    if (heightDifference > 0) {
      /**
       * 图片高度小于预览器高度，将图片居中：
       * 只需通过计算让图片的上下边界相同即可
       */
      const offsetY = heightDifference / 2 - edge.top;
      currentOffset = currentOffset.add(new ImagePreviewPosition(0, offsetY))
    }
    else {
      /**
       * 图片高度大于预览器高度，判断图片与预览器之间是否有空白
       * 如果有空白，则通过计算让图片的左右边界相同
       */
      if (edge.top > 0) {
        currentOffset = currentOffset.subtract(new ImagePreviewPosition(0, edge.top))
      }
      else if (edge.bottom > 0) {
        currentOffset = currentOffset.add(new ImagePreviewPosition(0, edge.bottom))
      }
    }
    // 宽度差
    const widthDifference = state.previewSize.width - state.getRealImageSize(scale).width;
    if (widthDifference > 0) {
      /**
       * 图片宽度小于预览器宽度，将图片居中：
       * 只需计算让图片的左右边界相同即可
       */
      const offsetX = widthDifference / 2 - edge.left;
      currentOffset = currentOffset.add(new ImagePreviewPosition(offsetX, 0))
    }
    else {
      /**
       * 图片宽度大于预览器宽度，判断图片与预览器之间是否有空白
       * 如果有空白，则通过计算让图片的左右边界相同
       */
      if (edge.left > 0) {
        currentOffset = currentOffset.subtract(new ImagePreviewPosition(edge.left, 0))
      }
      else if (edge.right > 0) {
        currentOffset = currentOffset.add(new ImagePreviewPosition(edge.right, 0))
      }
    }
    state.offset = currentOffset
  }

  /**
   * 重置
   */
  public reset(): void {
    this.state.scale = 1;
    this.state.offset = new ImagePreviewPosition();
    this.state.lastScale = 1;
    this.state.lastOffset = new ImagePreviewPosition();
    this.state.lastDistance = {
      left: 0,
      top: 0,
      right: 0,
      bottom: 0
    }
  }
}


