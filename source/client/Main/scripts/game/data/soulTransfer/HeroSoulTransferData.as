package game.data.soulTransfer
{
   import game.data.BindableData;
   import game.net.NetConst;
   
   public final class HeroSoulTransferData extends BindableData
   {
      
      private var _list:Array;
      
      public function HeroSoulTransferData()
      {
         super();
      }
      
      public function isHeroTransfered(param1:uint) : Boolean
      {
         if(this._list)
         {
            return this._list.indexOf(param1) >= 0;
         }
         return false;
      }
      
      override protected function parseProtoData(param1:Object) : void
      {
         this._list = param1 as Array;
      }
      
      override protected function getRemoteMethod() : String
      {
         return NetConst.CS_GET_SOUL_TRANSFER_INFO;
      }
      
      public function addTransferHero(param1:uint) : void
      {
         if(Boolean(this._list) && this._list.indexOf(param1) < 0)
         {
            this._list.push(param1);
         }
      }
      
      public function get list() : Array
      {
         return this._list;
      }
   }
}

