package manager
{
   import control.render.FrameCenterBaseOnTimer;
   import display.IRenderAbleOfTW;
   import flash.events.EventDispatcher;
   import flash.utils.Dictionary;
   import mmo.utils.FrameCenter;
   import mmo.utils.FrameCenterAdv;
   
   public final class RenderManagerTW extends EventDispatcher implements IRenderAbleOfTW
   {
      
      private static var _instance:RenderManagerTW;
      
      public static var frameCenter:FrameCenter;
      
      public static var frameAdv:FrameCenterAdv;
      
      private static var _speedUp:Boolean;
      
      public static var disposed:Boolean;
      
      private static var _showAnimation:Boolean = true;
      
      private var renderList:Vector.<IRenderAbleOfTW> = new Vector.<IRenderAbleOfTW>();
      
      private var _baseActionCounter:uint = 0;
      
      private var _lineCountDic:Dictionary = new Dictionary();
      
      public var jumpFrame:uint = 1;
      
      public function RenderManagerTW()
      {
         super();
      }
      
      public static function get instance() : RenderManagerTW
      {
         if(!_instance)
         {
            _instance = new RenderManagerTW();
         }
         return _instance;
      }
      
      public static function get showAnimation() : Boolean
      {
         return _showAnimation;
      }
      
      public static function set showAnimation(param1:Boolean) : void
      {
         _showAnimation = param1;
      }
      
      public function addToRenderList(param1:IRenderAbleOfTW) : void
      {
         this.renderList.push(param1);
      }
      
      public function startRender() : void
      {
         disposed = false;
         this.stopRender();
         if(!_speedUp)
         {
            frameCenter = new FrameCenter();
         }
         else
         {
            frameCenter = new FrameCenterBaseOnTimer();
         }
         frameAdv = new FrameCenterAdv(frameCenter);
         frameCenter.addFrame(this.upDate);
      }
      
      public function stopRender() : void
      {
         if(frameAdv)
         {
            frameAdv.stop();
            frameAdv = null;
         }
         if(frameCenter)
         {
            frameCenter.stop();
            frameCenter = null;
         }
      }
      
      public function hasRenderItem(param1:IRenderAbleOfTW) : Boolean
      {
         var _loc2_:uint = this.renderList.length;
         var _loc3_:uint = 0;
         while(_loc3_ < _loc2_)
         {
            if(this.renderList[_loc3_] == param1)
            {
               return true;
            }
            _loc3_++;
         }
         return false;
      }
      
      public function removeFromRenderList(param1:IRenderAbleOfTW) : void
      {
         var _loc2_:uint = this.renderList.length;
         var _loc3_:uint = 0;
         while(_loc3_ < _loc2_)
         {
            if(this.renderList[_loc3_] == param1)
            {
               this.renderList.splice(_loc3_,1);
               if(param1 is IRenderAbleOfTW)
               {
                  --this._baseActionCounter;
               }
               return;
            }
            _loc3_++;
         }
      }
      
      public function removeAll() : void
      {
         this.stopRender();
         var _loc1_:int = int(this.renderList.length);
         var _loc2_:Vector.<IRenderAbleOfTW> = this.renderList.concat();
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_.length)
         {
            if(_loc2_[_loc3_] != null)
            {
               _loc2_[_loc3_].dispose();
            }
            _loc3_++;
         }
         this.renderList.length = 0;
         this._lineCountDic = new Dictionary();
         disposed = true;
      }
      
      public function upDate() : void
      {
         var _loc1_:uint = this.renderList.length;
         var _loc2_:uint = 0;
         while(_loc2_ < this.renderList.length)
         {
            this.renderList[_loc2_].upDate();
            _loc2_++;
         }
      }
      
      public function get baseActionCounter() : uint
      {
         return this._baseActionCounter;
      }
      
      public function get speedUp() : Boolean
      {
         return _speedUp;
      }
      
      public function set speedUp(param1:Boolean) : void
      {
         _speedUp = param1;
      }
      
      public function dispose() : void
      {
         this.removeAll();
         this.stopRender();
      }
   }
}

