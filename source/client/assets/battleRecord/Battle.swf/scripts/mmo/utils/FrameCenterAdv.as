package mmo.utils
{
   import flash.utils.Dictionary;
   
   public class FrameCenterAdv
   {
      
      private var maxID:uint;
      
      private var frame:FrameCenter;
      
      private var arrItems:Array;
      
      private var dic:Dictionary;
      
      private var cache_Max:int;
      
      private var cache_Cur:int;
      
      private var offset:int;
      
      public function FrameCenterAdv(param1:FrameCenter)
      {
         super();
         this.frame = param1;
         this.cache_Max = 300;
         this.start();
      }
      
      public function start() : void
      {
         this.dic = new Dictionary(true);
         this.arrItems = [];
         this.frame.addFrame(this.run);
         this.cache_Cur = 0;
         this.offset = 0;
         this.maxID = 5;
      }
      
      public function stop() : void
      {
         this.frame.removeFrame(this.run);
      }
      
      private function run() : void
      {
         var _loc2_:int = 0;
         var _loc3_:Item = null;
         if(this.cache_Cur == this.cache_Max && Boolean(this.arrItems.length))
         {
            this.arrItems.splice(0,this.offset + 1);
            this.arrItems.length < this.cache_Max && (this.arrItems.length = this.cache_Max);
            this.cache_Cur = 0;
            this.offset = 0;
         }
         else
         {
            this.offset < this.arrItems.length - 1 && this.offset++;
         }
         ++this.cache_Cur;
         var _loc1_:Array = this.arrItems[this.offset];
         if(_loc1_)
         {
            for each(_loc2_ in _loc1_)
            {
               if(this.dic[_loc2_])
               {
                  _loc3_ = this.dic[_loc2_];
                  _loc3_.fn.apply(null,_loc3_.params);
                  if(_loc3_.isRepeat)
                  {
                     this.addFn(_loc2_,_loc3_.delayfrm);
                  }
                  else
                  {
                     this.clearForId(_loc2_);
                  }
               }
            }
            if(this.offset == this.arrItems.length - 1)
            {
               this.arrItems[this.offset] = null;
            }
         }
      }
      
      public function clearForId(param1:uint) : void
      {
         delete this.dic[param1];
      }
      
      public function delayedCall(param1:int, param2:Function, param3:Array = null) : uint
      {
         if(param1 < 1)
         {
            param1 = 1;
         }
         var _loc4_:Item = new Item();
         _loc4_.fn = param2;
         _loc4_.params = param3;
         _loc4_.delayfrm = param1;
         this.dic[this.maxID] = _loc4_;
         this.addFn(this.maxID,param1);
         return this.maxID++;
      }
      
      private function addFn(param1:int, param2:int) : void
      {
         var _loc3_:int = param2 + this.offset;
         !this.arrItems[_loc3_] && (this.arrItems[_loc3_] = []);
         this.arrItems[_loc3_].push(param1);
      }
      
      public function setInterval(param1:int, param2:Function, param3:Array = null) : uint
      {
         if(param1 < 1)
         {
            param1 = 1;
         }
         var _loc4_:Item = new Item();
         _loc4_.fn = param2;
         _loc4_.params = param3;
         _loc4_.delayfrm = param1;
         _loc4_.isRepeat = true;
         this.dic[this.maxID] = _loc4_;
         this.addFn(this.maxID,param1);
         return this.maxID++;
      }
   }
}

class Item
{
   
   public var delayfrm:int;
   
   public var fn:Function;
   
   public var params:Array;
   
   public var isRepeat:Boolean;
   
   public function Item()
   {
      super();
   }
}
