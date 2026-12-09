package mergeservereventsmodule.mvc.model.vo
{
   public class RewardDataVO
   {
      
      private var _titles:Array;
      
      private var _shorts:Array;
      
      private var _reward:Array;
      
      private var _startX:Number = 0;
      
      private var _startY:Number;
      
      private var _colW:Vector.<Number>;
      
      private var _colCSS:Vector.<String>;
      
      private var _splitVOffset:Number = -6;
      
      private var _splitHTop:Number = 5;
      
      private var _splitHDown:Number = 1;
      
      private var _received:Boolean = false;
      
      private var _last:int = 0;
      
      public function RewardDataVO()
      {
         super();
      }
      
      public function get titles() : Array
      {
         return this._titles;
      }
      
      public function set titles(param1:Array) : void
      {
         this._titles = param1;
      }
      
      public function get shorts() : Array
      {
         return this._shorts;
      }
      
      public function set shorts(param1:Array) : void
      {
         this._shorts = param1;
      }
      
      public function get reward() : Array
      {
         return this._reward;
      }
      
      public function set reward(param1:Array) : void
      {
         this._reward = param1;
      }
      
      public function get startX() : Number
      {
         return this._startX;
      }
      
      public function set startX(param1:Number) : void
      {
         this._startX = param1;
      }
      
      public function get startY() : Number
      {
         return this._startY;
      }
      
      public function set startY(param1:Number) : void
      {
         this._startY = param1;
      }
      
      public function get colW() : Vector.<Number>
      {
         return this._colW;
      }
      
      public function set colW(param1:Vector.<Number>) : void
      {
         this._colW = param1;
      }
      
      public function get colCSS() : Vector.<String>
      {
         return this._colCSS;
      }
      
      public function set colCSS(param1:Vector.<String>) : void
      {
         this._colCSS = param1;
      }
      
      public function get splitVOffset() : Number
      {
         return this._splitVOffset;
      }
      
      public function set splitVOffset(param1:Number) : void
      {
         this._splitVOffset = param1;
      }
      
      public function get splitHTop() : Number
      {
         return this._splitHTop;
      }
      
      public function set splitHTop(param1:Number) : void
      {
         this._splitHTop = param1;
      }
      
      public function get splitHDown() : Number
      {
         return this._splitHDown;
      }
      
      public function set splitHDown(param1:Number) : void
      {
         this._splitHDown = param1;
      }
      
      public function get last() : int
      {
         return this._last;
      }
      
      public function set last(param1:int) : void
      {
         this._last = param1;
      }
      
      public function get received() : Boolean
      {
         return this._received;
      }
      
      public function set received(param1:Boolean) : void
      {
         this._received = param1;
      }
   }
}

