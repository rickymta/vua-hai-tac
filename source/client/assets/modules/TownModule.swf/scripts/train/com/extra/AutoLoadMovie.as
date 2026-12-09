package train.com.extra
{
   import mmo.Core;
   import mmo.utils.dataLoader.model.FrameArray;
   
   public class AutoLoadMovie extends BitmapMovie
   {
      
      private var _url:String;
      
      private var _isStop:Boolean;
      
      private var isGc:Boolean;
      
      public function AutoLoadMovie()
      {
         super();
      }
      
      override public function stop() : void
      {
         this._isStop = true;
         super.stop();
      }
      
      override public function play() : void
      {
         this._isStop = false;
         if(this.imgArr)
         {
            super.play();
         }
      }
      
      override public function dispose() : void
      {
         this.isGc = true;
         super.dispose();
      }
      
      public function setUrl(param1:String, param2:Function = null, param3:Array = null, param4:Function = null, param5:Array = null) : void
      {
         var complete:Function = null;
         var value:String = param1;
         var onComplete:Function = param2;
         var fnCompParams:Array = param3;
         var loadComplete:Function = param4;
         var loadCompleteParams:Array = param5;
         complete = function():void
         {
            if(_url != value || isGc)
            {
               return;
            }
            if(loadComplete != null)
            {
               loadComplete.apply(null,loadCompleteParams);
            }
            var _loc1_:FrameArray = Core.dataLib.getArray(_url) as FrameArray;
            initData(_loc1_,_loc1_.speed,0,-1,_loc1_.isLoop,onComplete,fnCompParams);
            if(!_isStop)
            {
               play();
            }
         };
         if(value == this._url)
         {
            return;
         }
         if(this.bitmapData)
         {
            this.bitmapData = null;
         }
         this._url = value;
         super.stop();
         if(Core.dataLib.chkData(this._url))
         {
            complete();
         }
         else
         {
            Core.dataLib.load([this._url],complete,null,null,0,null,3);
         }
      }
   }
}

