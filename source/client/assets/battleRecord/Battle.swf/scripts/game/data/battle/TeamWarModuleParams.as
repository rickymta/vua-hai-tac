package game.data.battle
{
   import flash.utils.ByteArray;
   import util.Base64Coder;
   
   public class TeamWarModuleParams
   {
      
      public var battleString:String;
      
      public var hid:uint;
      
      public var gainItem:Object;
      
      public function TeamWarModuleParams()
      {
         super();
      }
      
      public function des() : String
      {
         var _loc1_:ByteArray = null;
         if(this.gainItem != null)
         {
            _loc1_ = new ByteArray();
            _loc1_.writeObject(this.gainItem);
            _loc1_.position = 0;
            return "battleString:" + this.battleString + ",\nhid:" + this.hid + " ,\ngainItem:" + Base64Coder.encodeByteArray(_loc1_);
         }
         return "battleString:" + this.battleString + ",\nhid:" + this.hid + " ,\ngainItem: null";
      }
   }
}

