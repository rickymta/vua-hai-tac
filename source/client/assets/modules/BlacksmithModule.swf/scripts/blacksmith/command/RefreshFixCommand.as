package blacksmith.command
{
   import game.data.MainData;
   import game.items.ItemManager;
   import game.items.framework.items.Equipment;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import game.xmlParsers.user.VIPManager;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class RefreshFixCommand extends SimpleCommand
   {
      
      private var _equipmentID:int;
      
      public function RefreshFixCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         this._equipmentID = param1.getBody().equipmentID;
         var _loc2_:int = int(param1.getBody().useGold);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_FORGE_FIXEDREFRESH,this.onComplete);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_FORGE_FIXEDREFRESH,new SocketCallback(NetConst.RE_FORGE_FIXEDREFRESH,[this._equipmentID,_loc2_]),this._equipmentID,_loc2_);
      }
      
      private function onComplete(param1:SocketDataEvent) : void
      {
         var _loc3_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_FORGE_FIXEDREFRESH,this.onComplete);
         if(!param1.data.refresh_success)
         {
            return;
         }
         var _loc2_:Equipment = ItemManager.getInstance().getItemInstanceByID(int(param1.callbackParames[0])) as Equipment;
         if(param1.callbackParames[1] == 1)
         {
            MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num - _loc2_.fix_fresh_costbelly;
         }
         else
         {
            _loc3_ = int(VIPManager.instance.getVIPDataByVIP(MainData.getInstance().userData.vip).getEquipFresh_CostByType(param1.callbackParames[1]));
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc3_;
         }
         _loc2_.potentiality_fixed_refresh = param1.data.potentiality;
         sendNotification(NoticeConst.SC_REFRESH,_loc2_);
      }
   }
}

