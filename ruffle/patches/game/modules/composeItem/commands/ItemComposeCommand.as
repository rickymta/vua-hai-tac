package game.modules.composeItem.commands
{
   import game.compose.IItemCompose;
   import game.compose.ItemComposeManager;
   import game.data.MainData;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ui.control.PopUpCenter;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ItemComposeCommand extends SimpleCommand
   {
      
      private var _gemCompose:IItemCompose;
      
      public function ItemComposeCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:int = int(param1.getBody());
         this._gemCompose = ItemComposeManager.getGemComposeInfoByComposeID(_loc2_);
         if(this._gemCompose.needBely > MainData.getInstance().userData.belly_num)
         {
            PopUpCenter.alertWin("Không đủ Beri");
            return;
         }
         if(MainData.getInstance().bagData.userBag.getLastGridsNum() <= 0)
         {
            PopUpCenter.alertWin("Túi đồ đã đầy, không thể hợp thành");
            return;
         }
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GEM_COMPOSE,this.getData);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GEM_COMPOSE,new SocketCallback(NetConst.RE_GEM_COMPOSE),this._gemCompose.composeID,1);
      }
      
      private function getData(param1:SocketDataEvent) : void
      {
         var _loc2_:* = undefined;
         var _loc3_:game.items.framework.items.Item = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GEM_COMPOSE,this.getData);
         if(param1.data.compose_success)
         {
            for(_loc2_ in param1.data.compose_items)
            {
               _loc3_ = ItemFactory.creatItem(param1.data.compose_items[_loc2_]);
               MainData.getInstance().bagData.setGridItem(_loc2_,_loc3_);
            }
            sendNotification(NoticeConst.SC_GEM_COMPOSE);
         }
         else
         {
            PopUpCenter.alertWin("Hợp thành thất bại");
         }
      }
   }
}

