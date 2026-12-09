package model
{
   import flash.display.BitmapData;
   import flash.geom.Rectangle;
   
   public class SpriteSheetADT
   {
      
      public var bitmapData:BitmapData;
      
      public var displayPostions:Vector.<Rectangle>;
      
      public var bitmapOnSourcePostion:Vector.<Rectangle>;
      
      public var bitmapDataList:Vector.<BitmapData>;
      
      public var sourceName:String;
      
      public var keyFrames:Vector.<uint>;
      
      public var scale:uint = 1;
      
      private var transformRectangle:Rectangle = new Rectangle();
      
      public function SpriteSheetADT()
      {
         super();
      }
      
      private function getBitmapDataFromSourceByRectangle(param1:Rectangle) : BitmapData
      {
         var _loc3_:BitmapData = null;
         var _loc2_:Vector.<uint> = this.bitmapData.getVector(param1);
         if(Boolean(_loc2_) && _loc2_.length > 0)
         {
            _loc3_ = new BitmapData(param1.width,param1.height,true,16777215);
            this.transformRectangle.width = param1.width;
            this.transformRectangle.height = param1.height;
            _loc3_.setVector(this.transformRectangle,_loc2_);
         }
         return _loc3_;
      }
      
      private function getBitmapDataByFrame(param1:uint) : BitmapData
      {
         if(param1 == 0 || param1 >= this.bitmapOnSourcePostion.length)
         {
            param1 = 1;
         }
         var _loc2_:Rectangle = this.bitmapOnSourcePostion[param1 - 1];
         return this.getBitmapDataFromSourceByRectangle(_loc2_);
      }
      
      public function indexBitmapDataByFrame(param1:uint) : BitmapData
      {
         if(param1 == 0 || param1 >= this.bitmapOnSourcePostion.length)
         {
            param1 = 1;
         }
         if(this.bitmapDataList)
         {
            return this.bitmapDataList[param1 - 1];
         }
         return this.getBitmapDataByFrame(param1);
      }
      
      public function getBitmapDisplayPostionByFrame(param1:uint) : Rectangle
      {
         if(param1 == 0 || param1 >= this.displayPostions.length)
         {
            param1 = 1;
         }
         return this.displayPostions[param1 - 1];
      }
      
      public function ini() : void
      {
         var _loc3_:BitmapData = null;
         this.bitmapDataList = new Vector.<BitmapData>();
         var _loc1_:int = int(this.bitmapOnSourcePostion.length);
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_)
         {
            _loc3_ = this.getBitmapDataByFrame(_loc2_ + 1);
            this.bitmapDataList.push(_loc3_);
            _loc2_++;
         }
      }
      
      public function get isNull() : Boolean
      {
         if(this.bitmapData == null || this.displayPostions == null || this.bitmapOnSourcePostion == null || this.sourceName == null)
         {
            return true;
         }
         return false;
      }
   }
}

