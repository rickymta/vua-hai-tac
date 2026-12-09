package mmo.utils.dataLoader.model
{
   import flash.utils.Dictionary;
   
   public dynamic class FrameArray extends Array
   {
      
      private static var dic:Dictionary = new Dictionary();
      
      public var maxFrame:int;
      
      public var speed:int;
      
      public var isLoop:Boolean;
      
      private var _ref:int;
      
      public function FrameArray()
      {
         super();
         dic[this] = this;
      }
      
      public static function freeAll() : void
      {
         var _loc1_:FrameArray = null;
         for each(_loc1_ in dic)
         {
            _loc1_.dispose();
         }
      }
      
      public static function freeIdle() : void
      {
         var _loc1_:FrameArray = null;
         for each(_loc1_ in dic)
         {
            if(!_loc1_.ref)
            {
               _loc1_.dispose();
            }
         }
      }
      
      public function addRef() : void
      {
         this._ref += 1;
      }
      
      public function get ref() : int
      {
         return this._ref;
      }
      
      public function delRef() : void
      {
         if(this._ref > 0)
         {
            --this._ref;
         }
      }
      
      public function dispose() : void
      {
         var _loc2_:FixBitmapData = null;
         var _loc1_:int = 0;
         while(_loc1_ < this.length)
         {
            _loc2_ = this[_loc1_];
            _loc2_.dipose();
            _loc1_++;
         }
      }
   }
}

