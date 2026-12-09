package copy.proxy
{
   import game.data.MainData;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class UserDataInCopyProxy extends Proxy
   {
      
      public static const NAME:String = "copy.proxy.UserDataInCopyProxy";
      
      public function UserDataInCopyProxy()
      {
         super(NAME,MainData.getInstance().userData);
         MainData.getInstance().userData.bindSetter("gold_num",this.onGoldChange);
         MainData.getInstance().userData.bindSetter("belly_num",this.onBellyChange);
      }
      
      private function onGoldChange(param1:int) : void
      {
      }
      
      private function onBellyChange(param1:int) : void
      {
      }
      
      public function get belly() : Number
      {
         return MainData.getInstance().userData.belly_num;
      }
      
      public function get gold() : Number
      {
         return MainData.getInstance().userData.gold_num;
      }
      
      public function get bloodPackageFull() : Boolean
      {
         return MainData.getInstance().userData.bloodPackageFull();
      }
   }
}

