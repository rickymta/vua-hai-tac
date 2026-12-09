package sailBoat.mvc.proxy
{
   import game.data.MainData;
   import game.data.state.RoomBuilding;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import game.rooms.RoomsLib;
   import mmo.ext.font.TextFormatLib;
   import mx.utils.StringUtil;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class CabinProxy extends Proxy
   {
      
      public static const NAME:String = "sailBoat.mvc.proxy.CabinProxy";
      
      public function CabinProxy()
      {
         super(NAME);
      }
      
      public function openCabin(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_SHIP_OPENNEWCABIN,this.openCabinHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_SHIP_OPENNEWCABIN,new SocketCallback(NetConst.RE_SHIP_OPENNEWCABIN,[param1]),param1);
      }
      
      private function openCabinHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_SHIP_OPENNEWCABIN,this.openCabinHandler);
         if(param1.data == "ok")
         {
            _loc2_ = int(param1.callbackParames[0]);
            MainData.getInstance().shipData.addRoom({
               "id":_loc2_,
               "level":1
            });
            sendNotification(NoticeConst.SC_OPEN_SAILBOAT_CABIN,_loc2_);
            sendNotification(RoomsLib.getNoticeName(_loc2_));
         }
      }
      
      public function refitCabin() : void
      {
         var _loc1_:int = int(MainData.getInstance().shipData.getRefitBoatType());
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_SAILBOAT_REFITCABIN,this.refitCabinHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_SAILBOAT_REFITCABIN,new SocketCallback(NetConst.RE_SAILBOAT_REFITCABIN,[_loc1_]),_loc1_);
      }
      
      private function refitCabinHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_SAILBOAT_REFITCABIN,this.refitCabinHandler);
         if(param1.data == "ok")
         {
            MainData.getInstance().shipData.boat_type = param1.callbackParames[0];
            sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_SailBoatModule,ModuleParams.act_Open));
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("sail.41"),MainData.getInstance().shipData.boadName),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
      }
      
      public function upgradeCabin(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_CABIN_UPGRADE,this.cabinUpgrade_Handler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_CABIN_UPGRADE,new SocketCallback(NetConst.RE_CABIN_UPGRADE,[param1]),param1);
      }
      
      private function cabinUpgrade_Handler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Array = null;
         var _loc4_:Array = null;
         var _loc5_:int = 0;
         var _loc6_:Object = null;
         var _loc7_:RoomBuilding = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_CABIN_UPGRADE,this.cabinUpgrade_Handler);
         if(param1.data != "err")
         {
            _loc2_ = int(param1.callbackParames[0]);
            MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num - MainData.getInstance().shipData.getRoomByRoomID(_loc2_).costBelly;
            MainData.getInstance().shipData.getRoomByRoomID(_loc2_).level = MainData.getInstance().shipData.getRoomByRoomID(_loc2_).level + 1;
            _loc3_ = Array(param1.data);
            _loc4_ = MainData.getInstance().roomBuild.getBuilding();
            _loc5_ = 0;
            while(_loc5_ < _loc3_[0].length)
            {
               _loc6_ = _loc3_[0][_loc5_];
               _loc7_ = _loc4_[_loc5_];
               if(_loc7_.endTime != _loc6_["endtime"] && _loc7_._status != _loc6_["state"])
               {
                  MainData.getInstance().roomBuild.updateBuild(_loc5_,new RoomBuilding(_loc6_));
               }
               else if(_loc7_.endTime != _loc6_["endtime"])
               {
                  MainData.getInstance().roomBuild.updateBuildCDTime(_loc5_,_loc6_["endtime"]);
               }
               else if(_loc7_._status != _loc6_["state"])
               {
                  MainData.getInstance().roomBuild.updateBuildStatus(_loc5_,_loc6_["state"]);
               }
               _loc5_++;
            }
            sendNotification(NoticeConst.SHOW_EFFECT_MC,{
               "mc":"UpLevelMC",
               "module":ModuleName.module_BaseShipCabin
            });
            sendNotification(NoticeConst.SHOW_EFFECT_MC,{
               "mc":"ParticleMC",
               "module":ModuleName.module_BaseShipCabin
            });
            sendNotification(NoticeConst.SC_CABIN_UPGRADE,_loc2_);
         }
      }
   }
}

