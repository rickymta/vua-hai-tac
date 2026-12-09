package game.modules.battle.cache
{
   import flash.display.DisplayObject;
   import flash.utils.getQualifiedClassName;
   import game.modules.battle.util.NameTool;
   import util.DisplayHelper;
   
   public class CacheManager
   {
      
      public static const MAX_CACHE:uint = 10000;
      
      public static const MIN_CACHE:uint = 1;
      
      private var maxCacheNum:uint = 100;
      
      private var typeDictionary:Object;
      
      private var cacheData:Object;
      
      private var currentNum:uint;
      
      private var minUse:CacheNodeInfo;
      
      private var maxNodeCache:uint = 5;
      
      public function CacheManager(param1:uint = 100, param2:uint = 5)
      {
         super();
         this.currentNum = 0;
         this.cacheData = new Object();
         this.typeDictionary = new Object();
         this.maxNodeCache = param2;
         if(param1 >= MIN_CACHE && param1 <= MAX_CACHE)
         {
            this.maxCacheNum = param1;
         }
      }
      
      public function push(param1:Object) : void
      {
         var _loc4_:String = null;
         var _loc5_:String = null;
         var _loc2_:String = getQualifiedClassName(param1);
         if(param1 is DisplayObject)
         {
            DisplayHelper.removeFromStage(param1 as DisplayObject);
         }
         var _loc3_:CacheNodeInfo = this.typeDictionary[_loc2_];
         if(_loc3_ == null)
         {
            _loc3_ = new CacheNodeInfo(_loc2_);
            this.typeDictionary[_loc2_] = _loc3_;
         }
         if(_loc3_.namelist.length < this.maxNodeCache)
         {
            _loc4_ = NameTool.createUniqueName(param1);
            _loc3_.pushNodeName(_loc4_);
            this.cacheData[_loc4_] = param1;
            ++this.currentNum;
            if(!this.minUse)
            {
               this.minUse = _loc3_;
            }
            else if(this.minUse.hit > _loc3_.hit)
            {
               this.minUse = _loc3_;
            }
            if(this.currentNum > this.maxCacheNum)
            {
               --this.currentNum;
               _loc5_ = this.minUse.shiftOneNodeName();
               delete this.cacheData[_loc5_];
               if(this.minUse.namelist.length == 0)
               {
                  delete this.typeDictionary[this.minUse.key];
               }
            }
         }
      }
      
      public function get(param1:String) : Object
      {
         var _loc3_:String = null;
         var _loc4_:Object = null;
         var _loc2_:CacheNodeInfo = this.typeDictionary[param1];
         if(_loc2_)
         {
            _loc3_ = _loc2_.shiftOneNodeName();
            _loc4_ = this.cacheData[_loc3_];
            delete this.cacheData[_loc3_];
            if(_loc2_.namelist.length == 0)
            {
               delete this.typeDictionary[param1];
            }
            if(this.minUse)
            {
               if(_loc2_.namelist.length != 0 && this.minUse.hit < _loc2_.hit)
               {
                  this.minUse = _loc2_;
               }
            }
            --this.currentNum;
            return _loc4_;
         }
         throw new Error("未检测到类型:" + param1);
      }
      
      public function hasElement(param1:String) : Boolean
      {
         var _loc2_:CacheNodeInfo = this.typeDictionary[param1];
         if(_loc2_ != null)
         {
            return true;
         }
         return false;
      }
      
      public function delect(param1:String) : void
      {
         var _loc3_:Vector.<String> = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:CacheNode = null;
         var _loc2_:CacheNodeInfo = this.typeDictionary[param1];
         if(_loc2_)
         {
            _loc3_ = _loc2_.namelist;
            _loc4_ = int(_loc3_.length);
            _loc5_ = 0;
            while(_loc5_ < _loc4_)
            {
               _loc6_ = this.cacheData[_loc3_[_loc5_]];
               if(_loc6_)
               {
                  _loc6_.dispose();
               }
               _loc5_++;
            }
            _loc2_.reset();
            delete this.typeDictionary[param1];
         }
      }
      
      private function deleteByUniqueName(param1:String) : void
      {
      }
      
      private function deleteTypeNode(param1:String) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:CacheNodeInfo = this.typeDictionary[param1];
         if(_loc2_)
         {
            _loc3_ = int(_loc2_.namelist.length);
            _loc4_ = 0;
            while(_loc4_ < _loc3_)
            {
               delete this.cacheData[_loc2_.shiftOneNodeName()];
               _loc4_++;
            }
         }
         delete this.typeDictionary[param1];
      }
      
      public function dispose() : void
      {
         this.minUse = null;
         this.cacheData = new Object();
         this.typeDictionary = new Object();
      }
   }
}

