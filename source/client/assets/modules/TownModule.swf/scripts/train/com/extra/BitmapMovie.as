package train.com.extra
{
   import flash.display.Bitmap;
   import mmo.Core;
   import mmo.utils.dataLoader.model.FixBitmapData;
   import mmo.utils.dataLoader.model.FrameArray;
   
   public class BitmapMovie extends Bitmap
   {
      
      protected var imgArr:Array;
      
      protected var speedFrame:int;
      
      protected var loopInx:int;
      
      protected var startIndex:int;
      
      protected var waitFrame:int;
      
      protected var index:int;
      
      protected var isPause:Boolean;
      
      public var fnComplete:Function;
      
      public var loopFnComplete:Function;
      
      public var loopFnParams:Array;
      
      public var fnParams:Array;
      
      public var fx:int;
      
      public var fy:int;
      
      private var _isLoop:Boolean;
      
      private var _isRender:Boolean = true;
      
      public function BitmapMovie()
      {
         super();
      }
      
      public function initData(param1:Array, param2:int, param3:int, param4:int = -1, param5:Boolean = true, param6:Function = null, param7:Array = null) : void
      {
         this.delRef();
         this.imgArr = param1;
         this.startIndex = param3;
         this.speedFrame = param2;
         this.loopInx = param4 == -1 ? int(this.imgArr.length) : param4;
         this._isLoop = param5;
         this.index = 0;
         this.waitFrame = param2;
         this.fnComplete = param6;
         this.fnParams = param7;
         this.addRef();
      }
      
      protected function delRef() : void
      {
         var _loc1_:FrameArray = this.imgArr as FrameArray;
         if(_loc1_)
         {
            _loc1_.delRef();
         }
      }
      
      protected function addRef() : void
      {
         FrameArray(this.imgArr).addRef();
      }
      
      public function set isRender(param1:Boolean) : void
      {
         if(param1 && param1 != this._isRender)
         {
            this.waitFrame = this.speedFrame;
         }
         this._isRender = param1;
      }
      
      public function get isRender() : Boolean
      {
         return this._isRender;
      }
      
      public function play() : void
      {
         if(this.imgArr.length == 1)
         {
            this.goToFrame(0);
            return;
         }
         Core.frameCenter.addFrame(this.enterFrame);
         this.waitFrame = this.speedFrame;
      }
      
      protected function enterFrame() : void
      {
         ++this.waitFrame;
         if(this.waitFrame >= this.speedFrame)
         {
            this.nextFrame();
         }
      }
      
      protected function nextFrame() : void
      {
         this.waitFrame = 0;
         if(this.index == this.loopInx)
         {
            if(!this._isLoop)
            {
               this.stop();
               this.fnComplete && this.fnComplete.apply(null,this.fnParams);
               return;
            }
            this.index = 0;
            this.loopFnComplete && this.loopFnComplete.apply(null,this.loopFnParams);
         }
         this.goToFrame(this.startIndex + this.index);
         ++this.index;
      }
      
      public function goToEnd() : void
      {
         this.index = this.loopInx - 1;
         this.nextFrame();
      }
      
      public function gotoAndPlay(param1:int) : void
      {
         this.index = param1;
         this.play();
      }
      
      public function goToFrame(param1:int) : void
      {
         if(!this.imgArr || !this.imgArr[param1] || !this._isRender)
         {
            return;
         }
         var _loc2_:FixBitmapData = this.imgArr[param1];
         this.bitmapData = _loc2_.data;
         this.x = this.fx + _loc2_.fx;
         this.y = this.fy + _loc2_.fy;
      }
      
      public function dispose() : void
      {
         this.stop();
         this.delRef();
         this.bitmapData = null;
         this.imgArr = null;
      }
      
      public function stop() : void
      {
         Core.frameCenter.removeFrame(this.enterFrame);
      }
   }
}

