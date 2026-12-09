package train.map.avatar
{
   import mmo.utils.dataLoader.model.FixBitmapData;
   import mmo.utils.dataLoader.model.FrameArray;
   import train.com.extra.BitmapMovie;
   
   public class AvatarPart extends BitmapMovie
   {
      
      public var dir:int = -1;
      
      public var action:int = -1;
      
      public var type:int;
      
      private var _dic_imgArr:Object;
      
      private var _dic_speedFrame:Object;
      
      private var _dic_loopInx:Object;
      
      private var _dic_isLoop:Object;
      
      private var _maxDir:int = 2;
      
      public function AvatarPart(param1:int = 8)
      {
         super();
         this._dic_imgArr = {};
         this._dic_speedFrame = {};
         this._dic_isLoop = {};
         this._dic_loopInx = {};
         this._maxDir = param1;
      }
      
      public function get curAction() : int
      {
         return this.action;
      }
      
      public function get curDir() : int
      {
         return this.curDir;
      }
      
      public function initData_Part(param1:int, param2:Array, param3:int, param4:int = 0, param5:Boolean = true) : void
      {
         if(this._dic_imgArr[param1])
         {
            FrameArray(this._dic_imgArr[param1]).delRef();
         }
         FrameArray(param2).addRef();
         this._dic_imgArr[param1] = param2;
         this._dic_speedFrame[param1] = param3;
         this._dic_loopInx[param1] = param4 || param2.length / this._maxDir;
         this._dic_isLoop[param1] = param5;
      }
      
      public function refresh() : void
      {
         if(!this._dic_imgArr || !this._dic_speedFrame || !this._dic_loopInx || !this._dic_isLoop)
         {
            return;
         }
         this.initData(this._dic_imgArr[this.action],this._dic_speedFrame[this.action],this._dic_loopInx[this.action] * this.dir,this._dic_loopInx[this.action],Boolean(this._dic_isLoop[this.action]));
      }
      
      public function getOffsetImg(param1:int) : FixBitmapData
      {
         if(!imgArr)
         {
            return null;
         }
         return this.imgArr[param1] as FixBitmapData;
      }
      
      public function clearRender() : void
      {
         this.bitmapData = null;
      }
      
      public function setActionAndDir(param1:int, param2:int, param3:Boolean = true) : void
      {
         this.dir = param2;
         this.setAction(param1,param3);
      }
      
      public function setAction(param1:int, param2:Boolean = true) : void
      {
         this.action = param1;
         param2 && this.refresh();
      }
      
      public function setDir(param1:int, param2:Boolean = true) : void
      {
         this.dir = param1;
         param2 && this.refresh();
      }
      
      override protected function addRef() : void
      {
      }
      
      override protected function delRef() : void
      {
      }
      
      override public function dispose() : void
      {
         var _loc1_:FrameArray = null;
         for each(_loc1_ in this._dic_imgArr)
         {
            _loc1_.delRef();
         }
         this.imgArr = null;
         this._dic_imgArr = null;
         this._dic_speedFrame = null;
         this._dic_isLoop = null;
         this._dic_loopInx = null;
         super.dispose();
      }
      
      public function clone(param1:int = 4) : AvatarPart
      {
         var _loc2_:AvatarPart = new AvatarPart(this._maxDir);
         _loc2_._dic_imgArr = this._dic_imgArr;
         _loc2_._dic_loopInx = this._dic_loopInx;
         _loc2_._dic_isLoop = this._dic_isLoop;
         _loc2_._dic_speedFrame = this._dic_speedFrame;
         _loc2_.dir = param1 == -1 ? this.dir : param1;
         _loc2_.action = ActionType.stop;
         _loc2_.refresh();
         return _loc2_;
      }
   }
}

