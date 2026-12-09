package warena.model
{
   import util.Globalization;
   
   public class PrizeInfoOfArena
   {
      
      public var beili:uint;
      
      public var weiwang:uint;
      
      public var yueli:uint;
      
      public var gold:uint;
      
      public var positon:uint;
      
      public var prizeItem:Array = [];
      
      public function PrizeInfoOfArena()
      {
         super();
      }
      
      public function toShowString() : String
      {
         if(this.beili != 0 || this.weiwang != 0 || this.yueli != 0)
         {
            return this.beili + Globalization.getString("copyPrize.18") + ", " + this.weiwang + Globalization.getString("Globalization.173") + ", " + this.yueli + Globalization.getString("Globalization.174");
         }
         return Globalization.getString("user.8");
      }
   }
}

