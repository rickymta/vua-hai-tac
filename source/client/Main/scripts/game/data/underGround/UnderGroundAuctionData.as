package game.data.underGround
{
   import game.data.BindableData;
   import game.net.NetConst;
   
   public class UnderGroundAuctionData extends BindableData
   {
      
      public var hasTeamIdB:Boolean = false;
      
      public function UnderGroundAuctionData()
      {
         super();
      }
      
      override protected function getRemoteMethod() : String
      {
         return NetConst.CS_UNDERGROUND_GETINFO;
      }
      
      override protected function parseProtoData(param1:Object) : void
      {
         var _loc2_:int = 0;
         _loc2_ = int(param1.teamid);
         if(_loc2_ > 0)
         {
            this.hasTeamIdB = true;
         }
         else
         {
            this.hasTeamIdB = false;
         }
      }
   }
}

