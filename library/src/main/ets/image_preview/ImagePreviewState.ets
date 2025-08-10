import { ImageAnimUtil } from '../common/CommonUtil'
import { Offset, Position } from '@kit.ArkUI'

/**
 * 日期：2025/6/7
 */
@ObservedV2
export class ImagePreviewState {
  public readonly animUtil: ImageAnimUtil
  @Trace public scale: number = 1 // 缩放比例
  @Trace public center: ImagePreviewPosition = new ImagePreviewPosition()
  @Trace public offset: ImagePreviewPosition = new ImagePreviewPosition()
  @Trace public imageSize: ImagePreviewPosition = new ImagePreviewPosition() // 图片尺寸
  @Trace public previewSize: ImagePreviewPosition = new ImagePreviewPosition() // 预览尺寸
  public lastScale: number = 1 // 上一次缩放比例
  public lastOffset: ImagePreviewPosition = new ImagePreviewPosition() // 上一次偏移X
  public lastCenter: ImagePreviewPosition = new ImagePreviewPosition()
  public lastDistance: EdgeDistance = {
    top: 0,
    bottom: 0,
    left: 0,
    right: 0
  }

  constructor(uiContext: UIContext) {
    this.animUtil = new ImageAnimUtil(uiContext)
  }

  @Computed
  get realCenter(): ImagePreviewPosition {
    return this.center.add(this.previewSize.subtract(this.imageSize).divide(2))
  }


  @Computed
  get realImageSize(): ImagePreviewPosition {
    return this.imageSize.multiply(this.scale)
  }

  @Computed
  get realOffset(): ImagePreviewPosition {
    return this.offset.multiply(this.scale)
  }

  @Computed
  get edgeDistance(): EdgeDistance {
    const previewSize = this.previewSize
    const imageSize = this.imageSize
    const realImageSize = this.realImageSize
    const halfHeight = (previewSize.y - imageSize.y) / 2
    const halfWidth = (previewSize.x - imageSize.x) / 2
    const offset = this.offset

    const top = halfHeight + offset.y
    const bottom = previewSize.y - (top + realImageSize.y)
    const left = halfWidth + offset.x
    const right = previewSize.x - (left + realImageSize.x)
    return {
      top: top,
      bottom: bottom,
      left: left,
      right: right
    }
  }
}


export class ImagePreviewPosition implements Position {
  x: number
  y: number

  constructor(x: number = 0, y: number = 0) {
    this.x = x
    this.y = y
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



