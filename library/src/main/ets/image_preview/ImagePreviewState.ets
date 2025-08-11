import { Offset, Position } from '@kit.ArkUI'

/**
 * 日期：2025/6/7
 */
@ObservedV2
export class ImagePreviewState {
  @Trace public scale: number = 1 // 缩放比例
  @Trace public offset: ImagePreviewPosition = new ImagePreviewPosition()
  @Trace public imageSize: ImagePreviewPosition = new ImagePreviewPosition() // 图片尺寸
  @Trace public previewSize: ImagePreviewPosition = new ImagePreviewPosition() // 预览尺寸
  public touchPosition: ImagePreviewPosition = new ImagePreviewPosition()
  public lastScale: number = 1 // 上一次缩放比例
  public lastOffset: ImagePreviewPosition = new ImagePreviewPosition() // 上一次偏移X
  public lastDistance: EdgeDistance = {
    top: 0,
    bottom: 0,
    left: 0,
    right: 0
  }

  getRealImageSize(scale: number = this.scale): ImagePreviewPosition {
    return this.imageSize.multiply(scale)
  }

  getRealOffset(scale: number = this.scale): ImagePreviewPosition {
    return this.offset.multiply(scale)
  }

  getEdgeDistance(scale: number = this.scale, offset = this.offset): EdgeDistance {
    const previewSize = this.previewSize
    const imageSize = this.imageSize
    const realImageSize = this.getRealImageSize(scale)
    const halfHeight = (previewSize.height - imageSize.height) / 2
    const halfWidth = (previewSize.width - imageSize.width) / 2

    // 精度丢失，接近 0 时则认为时 0
    const truncateToZero = (value: number) => Math.abs(value) < 0.0000000001 ? 0 : value;
    const top = truncateToZero(halfHeight + offset.y)
    const bottom = truncateToZero(previewSize.height - (top + realImageSize.height))
    const left = truncateToZero(halfWidth + offset.x)
    const right = truncateToZero(previewSize.width - (left + realImageSize.width))
    return {
      top: top,
      bottom: bottom,
      left: left,
      right: right
    }
  }
}

@ObservedV2
export class ImagePreviewPosition implements Position {
  @Trace x: number
  @Trace y: number

  constructor(x: number = 0, y: number = 0) {
    this.x = x
    this.y = y
  }

  get width(): number {
    return this.x
  }

  get height(): number {
    return this.y
  }

  set width(value: number) {
    this.x = value
  }

  set height(value: number) {
    this.y = value
  }

  add(offset: Offset): ImagePreviewPosition {
    return new ImagePreviewPosition(this.x + offset.x, this.y + offset.y)
  }

  subtract(offset: Offset): ImagePreviewPosition {
    return new ImagePreviewPosition(this.x - offset.x, this.y - offset.y)
  }

  multiply(factor: number): ImagePreviewPosition {
    return new ImagePreviewPosition(this.x * factor, this.y * factor)
  }

  divide(factor: number): ImagePreviewPosition {
    return new ImagePreviewPosition(this.x / factor, this.y / factor)
  }
}


// 边缘距离

interface EdgeDistance {
  top: number
  bottom: number
  left: number
  right: number
}



