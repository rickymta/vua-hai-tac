package blacksmith.command
{
   import game.Environment;
   import game.data.MainData;
   import game.items.ItemManager;
   import game.items.framework.items.Equipment;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class RefreshRandomCommand extends SimpleCommand
   {
      
      public function RefreshRandomCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:int = int(param1.getBody().equipmentID);
         var _loc3_:Boolean = Boolean(param1.getBody().useGold);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_FORGE_RANDREFRESH,this.onComplete);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_FORGE_RANDREFRESH,new SocketCallback(NetConst.RE_FORGE_RANDREFRESH,[_loc2_,_loc3_]),_loc2_,_loc3_);
      }
      
      private function onComplete(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_FORGE_RANDREFRESH,this.onComplete);
         if(!param1.data.refresh_success)
         {
            return;
         }
         var _loc2_:Equipment = ItemManager.getInstance().getItemInstanceByID(int(param1.callbackParames[0])) as Equipment;
         if(Boolean(param1.callbackParames[1]))
         {
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - Environment.RANDOM_FRESH_COSTGOLD;
         }
         else
         {
            MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num - _loc2_.random_fresh_costbelly;
         }
         var _loc3_:Number = Number(MainData.getInstance().bagData.userBag.getItemGid(_loc2_));
         _loc2_.potentiality_rand_refresh = param1.data.potentiality;
         sendNotification(NoticeConst.SC_REFRESH,_loc2_);
      }
   }
}

