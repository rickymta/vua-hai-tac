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
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class RefreshRandReFreshAffirmCommand extends SimpleCommand
   {
      
      private var _equipmentID:int;
      
      public function RefreshRandReFreshAffirmCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         this._equipmentID = param1.getBody().equipmentID;
         var _loc2_:int = int(param1.getBody().hid);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_FORGE_RANDREFRESHAFFIRM,this.onComplete);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_FORGE_RANDREFRESHAFFIRM,new SocketCallback(NetConst.RE_FORGE_RANDREFRESHAFFIRM,[this._equipmentID,_loc2_]),this._equipmentID);
      }
      
      private function onComplete(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_FORGE_RANDREFRESHAFFIRM,this.onComplete);
         var _loc2_:Equipment = ItemManager.getInstance().getItemInstanceByID(this._equipmentID) as Equipment;
         var _loc3_:Number = Number(MainData.getInstance().bagData.userBag.getItemGid(_loc2_));
         if(param1.data)
         {
            if(_loc3_)
            {
               MainData.getInstance().bagData.setGridItem(_loc3_,_loc2_);
            }
            else
            {
               sendNotification(NoticeConst.SC_REFRESH_POTENTIALITY);
            }
            _loc2_.potentiality = _loc2_.potentiality_rand_refresh;
            _loc2_.potentiality_rand_refresh = null;
            _loc2_.potentiality_fixed_refresh = null;
            sendNotification(NoticeConst.SC_REFRESH_AFFIRM,{"equip":_loc2_});
            if(int(param1.callbackParames[1]) != 0)
            {
               sendNotification(NoticeConst.REFRESH_AFFIRM_FRESHEROINFO,param1.callbackParames[1]);
            }
         }
      }
   }
}

