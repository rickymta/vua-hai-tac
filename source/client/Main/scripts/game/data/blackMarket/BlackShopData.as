package game.data.blackMarket
{
   import game.data.BindableData;
   import game.data.MainData;
   import game.net.NetConst;
   
   public class BlackShopData extends BindableData
   {
      
      public var highExist:int;
      
      public var lowExist:int;
      
      public function BlackShopData()
      {
         super();
      }
      
      override protected function getRemoteMethod() : String
      {
         return NetConst.CS_BLACK_MARKET_INITINFO;
      }
      
      override protected function parseProtoData(param1:Object) : void
      {
         MainData.getInstance().userData.openBlackShopId = param1.BM_buy_type;
         MainData.getInstance().userData.isCloseBlackShopMC = param1.setting;
         this.highExist = param1[1].BMisappeared;
         this.lowExist = param1[2].BMisappeared;
      }
      
      public function IsShopExist() : Boolean
      {
         var _loc1_:Boolean = false;
         if(MainData.getInstance().userData.openBlackShopId != 0)
         {
            _loc1_ = true;
         }
         else if(this.highExist == 1 || this.lowExist == 1)
         {
            _loc1_ = true;
         }
         else
         {
            _loc1_ = false;
         }
         return _loc1_;
      }
   }
}

