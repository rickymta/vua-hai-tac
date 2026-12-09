package game.modules.rideDecoration.proxy
{
   import game.data.MainData;
   import game.data.bag.GridItem;
   import game.data.rideDecoration.RideDecorationData;
   import game.items.framework.items.ItemFactory;
   import game.modules.rideDecoration.manager.DecorationInfo;
   import game.modules.rideDecoration.manager.DecorationManager;
   import game.modules.rideDecoration.manager.EquipPositionInfo;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class DecorationProxy extends Proxy
   {
      
      public static const NAME:String = "game.modules.rideDecoration.proxy";
      
      public function DecorationProxy(param1:Object = null)
      {
         super(NAME,param1);
      }
      
      override public function onRegister() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_EQUIP_DECORATION,this.handleEquipResult);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_REINFORCE_DECORATION,this.handleReinforceResult);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_HORSEDECORATIONREFRESH,this.refreshHandler);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_HORSEDECORATIONREPLACE,this.replaceHandler);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_HORSEDECORATIONTRANSFER,this.transferHandler);
      }
      
      override public function onRemove() : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_EQUIP_DECORATION,this.handleEquipResult);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_REINFORCE_DECORATION,this.handleReinforceResult);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_HORSEDECORATIONREFRESH,this.refreshHandler);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_HORSEDECORATIONREPLACE,this.replaceHandler);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_HORSEDECORATIONTRANSFER,this.transferHandler);
      }
      
      public function equipDecoration(param1:int, param2:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_EQUIP_DECORATION,new SocketCallback(NetConst.RE_EQUIP_DECORATION,[param1,param2]),param2);
      }
      
      private function handleEquipResult(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:RideDecorationData = null;
         if(param1.data == "ok")
         {
            _loc2_ = int(param1.callbackParames[0]);
            _loc3_ = int(param1.callbackParames[1]);
            _loc4_ = MainData.getInstance().rideDecorationData;
            _loc4_.updateEquipByPosition(_loc2_,_loc3_);
            sendNotification(NoticeConst.SC_EQUIP_DECORATION,_loc3_);
            sendNotification(NoticeConst.CS_RIDE_DECORATION_PROPERTY);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("decotation.7"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
      
      public function replace(param1:Object) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_HORSEDECORATIONREPLACE,new SocketCallback(NetConst.RE_HORSEDECORATIONREPLACE,[param1.id]),param1.id);
      }
      
      public function replaceHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         if(param1.data.success == "ok")
         {
            _loc2_ = int(param1.callbackParames[0]);
            sendNotification(NoticeConst.SC_DECORATIONREPLACE,_loc2_);
         }
      }
      
      public function inHeritData(param1:Object) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_HORSEDECORATIONTRANSFER,new SocketCallback(NetConst.RE_HORSEDECORATIONTRANSFER,[param1]),param1[0],param1[1],param1[2]);
      }
      
      private function transferHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:Array = null;
         var _loc3_:DecorationInfo = null;
         var _loc4_:DecorationInfo = null;
         var _loc5_:Array = null;
         var _loc6_:Vector.<GridItem> = null;
         var _loc7_:String = null;
         if(param1.error == "ok")
         {
            _loc2_ = param1.callbackParames[0];
            if(param1.data.hasOwnProperty("baginfo"))
            {
               _loc6_ = new Vector.<GridItem>();
               for(_loc7_ in param1.data.baginfo)
               {
                  _loc6_.push(new GridItem(int(_loc7_),ItemFactory.creatItem(param1.data.baginfo[_loc7_])));
               }
               MainData.getInstance().bagData.setGridItems(_loc6_);
            }
            if(param1.data.hasOwnProperty("curgold"))
            {
               MainData.getInstance().userData.gold_num = param1.data.curgold;
            }
            _loc3_ = DecorationManager.getDecorationInfoById(_loc2_[1]);
            _loc4_ = DecorationManager.getDecorationInfoById(_loc2_[2]);
            _loc5_ = MainData.getInstance().rideDecorationData.getDecorationOldIDsNature(_loc3_.suitId,_loc2_[1]);
            MainData.getInstance().rideDecorationData.addOldNature(_loc4_.suitId,_loc2_[2],_loc5_.slice());
            MainData.getInstance().rideDecorationData.delOldNature(_loc3_.suitId,_loc2_[1]);
            sendNotification(NoticeConst.SC_HOUSEDECORATIONINHERIT);
            sendNotification(NoticeConst.CS_RIDE_DECORATION_PROPERTY);
         }
      }
      
      public function refreshNature(param1:Object) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_HORSEDECORATIONREFRESH,new SocketCallback(NetConst.RE_HORSEDECORATIONREFRESH,[param1]),param1.suitID,param1.ids);
      }
      
      public function refreshHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:Vector.<GridItem> = null;
         var _loc3_:String = null;
         if(param1.data.success == "ok")
         {
            MainData.getInstance().userData.gold_num = param1.data.curgold;
            if(param1.data.hasOwnProperty("baginfo"))
            {
               _loc2_ = new Vector.<GridItem>();
               for(_loc3_ in param1.data.baginfo)
               {
                  _loc2_.push(new GridItem(int(_loc3_),ItemFactory.creatItem(param1.data.baginfo[_loc3_])));
               }
               MainData.getInstance().bagData.setGridItems(_loc2_);
            }
            sendNotification(NoticeConst.SC_DECORATIONDEFTNATURE,[param1.data.refreshinfo,param1.callbackParames[0].ids]);
         }
      }
      
      public function reinforcePosition(param1:int, param2:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_REINFORCE_DECORATION,new SocketCallback(NetConst.RE_REINFORCE_DECORATION,[param1,param2]),param1,param2);
      }
      
      private function handleReinforceResult(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:RideDecorationData = null;
         var _loc5_:EquipPositionInfo = null;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         if(param1.data == "ok")
         {
            _loc2_ = int(param1.callbackParames[0]);
            _loc3_ = int(param1.callbackParames[1]);
            _loc4_ = MainData.getInstance().rideDecorationData;
            if(_loc3_ == 1)
            {
               _loc5_ = DecorationManager.getPositionInfoById(_loc2_);
               _loc6_ = int(_loc4_.getPositionInfoById(_loc2_).level);
               _loc7_ = _loc5_.getResourceById(_loc6_ + 1);
               _loc4_.resource -= _loc7_;
            }
            _loc4_.updateLevelByPosition(_loc2_);
            sendNotification(NoticeConst.SC_REINFORCE_DECORATION,{
               "pos":_loc2_,
               "isSuccess":true
            });
            if(_loc4_.getPositionInfoById(_loc2_).itemid != 0)
            {
               sendNotification(NoticeConst.CS_RIDE_DECORATION_PROPERTY);
            }
         }
         else
         {
            sendNotification(NoticeConst.SC_REINFORCE_DECORATION,{"isSuccess":false});
         }
      }
   }
}

