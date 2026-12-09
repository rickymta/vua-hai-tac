package game.modules.battle.cache
{
   public class CacheNodeInfo
   {
      
      private var _key:String;
      
      private var _namelist:Vector.<String>;
      
      private var _hit:uint = 0;
      
      public function CacheNodeInfo(param1:String)
      {
         super();
         this._key = param1;
         this._namelist = new Vector.<String>();
      }
      
      public function pushNodeName(param1:String) : void
      {
         if(this._namelist.indexOf(param1) < 0)
         {
            this._namelist.push(param1);
            ++this._hit;
            return;
         }
         throw new Error("CacheNodeInfo 插入了重复的key");
      }
      
      public function shiftOneNodeName() : String
      {
         var _loc2_:String = null;
         var _loc1_:uint = this._namelist.length;
         if(_loc1_ > 0)
         {
            _loc2_ = this._namelist[_loc1_ - 1];
            this._namelist.pop();
         }
         return _loc2_;
      }
      
      public function reset() : void
      {
         this._key = null;
         this._namelist = new Vector.<String>();
         this._hit = 0;
      }
      
      public function get key() : String
      {
         return this._key;
      }
      
      public function get namelist() : Vector.<String>
      {
         return this._namelist;
      }
      
      public function get hit() : uint
      {
         return this._hit;
      }
   }
}

