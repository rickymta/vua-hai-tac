package netRequestStruck
{
   public class RequestOneBattleStruck
   {
      
      public var battleid:int = -1;
      
      public var stageid:int = -1;
      
      public var loaded:Boolean;
      
      public function RequestOneBattleStruck()
      {
         super();
      }
      
      public function toArray() : Array
      {
         return [this.battleid,this.stageid];
      }
   }
}

