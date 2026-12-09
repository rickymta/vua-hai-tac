package game.modules.battle.cache
{
   public class CacheNode
   {
      
      public var prev:CacheNode;
      
      public var next:CacheNode;
      
      public var value:Object;
      
      public var key:Object;
      
      public var type:String;
      
      public function CacheNode()
      {
         super();
      }
      
      public function dispose() : void
      {
         this.prev = null;
         this.next = null;
         this.value = null;
         this.key = null;
         this.type = null;
      }
   }
}

