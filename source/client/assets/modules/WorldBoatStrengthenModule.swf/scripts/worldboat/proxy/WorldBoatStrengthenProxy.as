package worldboat.proxy
{
   import game.data.MainData;
   import game.data.ModuleData;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import mx.utils.StringUtil;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   import worldboat.mediator.WorldBoatStrengthenMediator;
   import worldboat.view.MonsterStrengthPanel;
   
   public class WorldBoatStrengthenProxy extends Proxy
   {
      
      public static const NAME:String = "worldboat.proxy.WorldBoatStrengthenProxy";
      
      private var _socket:BabelTimeSocket;
      
      public function WorldBoatStrengthenProxy()
      {
         super(NAME);
         this._socket = BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_BOAT_CHALLENGE);
      }
      
      public function getInfo() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_WORLD_BOAT_INFO,this.getInfoHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_WORLD_BOAT_INFO,new SocketCallback(NetConst.RE_WORLD_BOAT_INFO));
      }
      
      private function getInfoHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_WORLD_BOAT_INFO,this.getInfoHandler);
         sendNotification(NoticeConst.SC_GET_WORLDBOAT_INFO,param1.data);
      }
      
      public function strBoat(param1:int, param2:int, param3:int, param4:Boolean, param5:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_WORLD_BOAT_STRENGTHEN,this.strBoatReturnHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_WORLD_BOAT_STRENGTHEN,new SocketCallback(NetConst.RE_WORLD_BOAT_STRENGTHEN,[param1,param2,param4,param3]),param1,param2,param5);
      }
      
      private function strBoatReturnHandler(param1:SocketDataEvent) : void
      {
         var _loc6_:int = 0;
         var _loc7_:String = null;
         var _loc8_:Object = null;
         var _loc9_:int = 0;
         var _loc10_:String = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_WORLD_BOAT_STRENGTHEN,this.strBoatReturnHandler);
         var _loc2_:int = int((param1.callbackParames as Array)[0]);
         var _loc3_:int = int((param1.callbackParames as Array)[1]);
         var _loc4_:Boolean = Boolean((param1.callbackParames as Array)[2]);
         var _loc5_:int = int((param1.callbackParames as Array)[3]);
         if(param1.data != null)
         {
            _loc6_ = 0;
            _loc7_ = "";
            if(_loc3_ == 1)
            {
               MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num - _loc5_;
            }
            else
            {
               MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc5_ * param1.data.real_strenth_count;
            }
            if(param1.data.crit_attck != 0)
            {
               _loc6_ = int(param1.data.crit_attck);
               _loc7_ = Globalization.getString("crossservershipfightmodule.2");
            }
            else if(param1.data.crit_defence != 0)
            {
               _loc6_ = int(param1.data.crit_defence);
               _loc7_ = Globalization.getString("crossservershipfightmodule.3");
            }
            else if(param1.data.crit_hp != 0)
            {
               _loc6_ = int(param1.data.crit_hp);
               _loc7_ = Globalization.getString("crossservershipfightmodule.4");
            }
            if(_loc6_ != 0)
            {
               _loc10_ = StringUtil.substitute(Globalization.getString("worldBoatStrengthen.6"),param1.data.real_strenth_count,_loc7_,_loc6_);
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":_loc10_,
                  "textFormat":TextFormatLib.format_0x00FF00_12px
               });
            }
            else
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":StringUtil.substitute(Globalization.getString("MonsterStrength.12"),param1.data.real_strenth_count),
                  "textFormat":TextFormatLib.format_0x00FF00_12px
               });
            }
            sendNotification(NoticeConst.SC_STRENGTHEN_WORLDBOAT,param1.data);
            _loc8_ = param1.data;
            _loc9_ = int(_loc8_.boatAtt + _loc8_.boatDef + _loc8_.boatHp / 10);
            sendNotification(NoticeConst.WORLD_BOAT_VALUE_STRENGTHEN,_loc9_);
         }
      }
      
      public function strBoatOpen(param1:int, param2:int, param3:int, param4:Boolean, param5:int) : void
      {
         this._socket.regCallback(NetConst.RE_WORLD_BOAT_STRENGTHEN,this.strBoatOpenReturnHandler);
         this._socket.sendMessage(NetConst.CS_WORLD_BOAT_STRENGTHEN,new SocketCallback(NetConst.RE_WORLD_BOAT_STRENGTHEN,[param1,param2,param4,param3]),param1,param2,param5);
      }
      
      private function strBoatOpenReturnHandler(param1:SocketDataEvent) : void
      {
         var _loc6_:int = 0;
         var _loc7_:String = null;
         var _loc8_:Object = null;
         var _loc9_:int = 0;
         var _loc10_:String = null;
         this._socket.removeCallback(NetConst.RE_WORLD_BOAT_STRENGTHEN,this.strBoatOpenReturnHandler);
         var _loc2_:int = int((param1.callbackParames as Array)[0]);
         var _loc3_:int = int((param1.callbackParames as Array)[1]);
         var _loc4_:Boolean = Boolean((param1.callbackParames as Array)[2]);
         var _loc5_:int = int((param1.callbackParames as Array)[3]);
         if(param1.data != null)
         {
            ModuleData.crossServerShipFightGold -= _loc5_ * param1.data.real_strenth_count;
            sendNotification(NoticeConst.WORLD_BOAT_GOLD_CHANGE);
            _loc6_ = 0;
            _loc7_ = "";
            if(param1.data.crit_attck != 0)
            {
               _loc6_ = int(param1.data.crit_attck);
               _loc7_ = Globalization.getString("crossservershipfightmodule.2");
            }
            else if(param1.data.crit_defence != 0)
            {
               _loc6_ = int(param1.data.crit_defence);
               _loc7_ = Globalization.getString("crossservershipfightmodule.3");
            }
            else if(param1.data.crit_hp != 0)
            {
               _loc6_ = int(param1.data.crit_hp);
               _loc7_ = Globalization.getString("crossservershipfightmodule.4");
            }
            if(_loc6_ != 0)
            {
               _loc10_ = StringUtil.substitute(Globalization.getString("worldBoatStrengthen.6"),param1.data.real_strenth_count,_loc7_,_loc6_);
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":_loc10_,
                  "textFormat":TextFormatLib.format_0x00FF00_12px
               });
            }
            else
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":StringUtil.substitute(Globalization.getString("MonsterStrength.12"),param1.data.real_strenth_count),
                  "textFormat":TextFormatLib.format_0x00FF00_12px
               });
            }
            sendNotification(NoticeConst.SC_STRENGTHEN_WORLDBOAT,param1.data);
            _loc8_ = param1.data;
            _loc9_ = int(_loc8_.boatAtt + _loc8_.boatDef + _loc8_.boatHp / 10);
            sendNotification(NoticeConst.WORLD_BOAT_VALUE_STRENGTHEN,_loc9_);
         }
      }
      
      public function refreshBoat(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_WORLD_BOAT_REFRESH_BOATID,this.refreshBoatHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_WORLD_BOAT_REFRESH_BOATID,new SocketCallback(NetConst.RE_WORLD_BOAT_REFRESH_BOATID,[param1]),param1);
      }
      
      private function refreshBoatHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_WORLD_BOAT_REFRESH_BOATID,this.refreshBoatHandler);
         var _loc2_:int = int((param1.callbackParames as Array)[0]);
         var _loc3_:String = "crossservershipfightmodule.Front_" + _loc2_;
         if(param1.data)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("worldBoatStr.19"),
               "textFormat":TextFormatLib.format_0x00FF00_12px
            });
            sendNotification(NoticeConst.WORLD_BOAT_MAP_REFRESH_BOATFACE,_loc3_);
         }
      }
      
      public function getNepInfo() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_WORLDBOAT_GETNEPINFO,this.returnGetNepInfo);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_WORLDBOAT_GETNEPINFO,new SocketCallback(NetConst.RE_WORLDBOAT_GETNEPINFO));
      }
      
      private function returnGetNepInfo(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_WORLDBOAT_GETNEPINFO,this.returnGetNepInfo);
         if(param1.data)
         {
            sendNotification(NoticeConst.SC_GETNEPINFO,param1.data);
            if(param1.data.vip_free_nepattack == 1)
            {
               ModuleData.crossServerPetIsFree = true;
            }
            else
            {
               ModuleData.crossServerPetIsFree = false;
            }
         }
      }
      
      public function strengthNep(param1:int, param2:int, param3:int) : void
      {
         if(WorldBoatStrengthenMediator.isOpen)
         {
            this._socket.regCallback(NetConst.RE_WORLDBOAT_STRENGTHNEP,this.returnStrengthNep);
            this._socket.sendMessage(NetConst.CS_WORLDBOAT_STRENGTHNEP,new SocketCallback(NetConst.RE_WORLDBOAT_STRENGTHNEP,[param1,param2,param3]),param1,param2,param3);
         }
         else
         {
            BabelTimeSocket.getInstance().regCallback(NetConst.RE_WORLDBOAT_STRENGTHNEP,this.returnStrengthNep);
            BabelTimeSocket.getInstance().sendMessage(NetConst.CS_WORLDBOAT_STRENGTHNEP,new SocketCallback(NetConst.RE_WORLDBOAT_STRENGTHNEP,[param1,param2,param3]),param1,param2,param3);
         }
      }
      
      private function returnStrengthNep(param1:SocketDataEvent) : void
      {
         if(WorldBoatStrengthenMediator.isOpen)
         {
            this._socket.removeCallback(NetConst.RE_WORLDBOAT_STRENGTHNEP,this.returnStrengthNep);
         }
         else
         {
            BabelTimeSocket.getInstance().removeCallback(NetConst.RE_WORLDBOAT_STRENGTHNEP,this.returnStrengthNep);
         }
         if(param1.callbackParames[1] == 1)
         {
            MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num - MonsterStrengthPanel.ptStrengthenBelly;
         }
         else if(WorldBoatStrengthenMediator.isOpen)
         {
            ModuleData.crossServerShipFightGold -= MonsterStrengthPanel.strongStrengthenMoney * param1.data.real_strenth_count;
            sendNotification(NoticeConst.WORLD_BOAT_GOLD_CHANGE);
         }
         else
         {
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - MonsterStrengthPanel.strongStrengthenMoney * param1.data.real_strenth_count;
         }
         sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":StringUtil.substitute(Globalization.getString("MonsterStrength.12"),param1.data.real_strenth_count),
            "textFormat":TextFormatLib.format_0x00FF00_12px
         });
         if(param1.data)
         {
            sendNotification(NoticeConst.SC_STRENGTHNEP,param1.data);
         }
      }
      
      public function switchNepId(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_WORLDBOAT_SETNEPID,this.returnSwitchNepId);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_WORLDBOAT_SETNEPID,new SocketCallback(NetConst.RE_WORLDBOAT_SETNEPID,[param1]),param1);
      }
      
      private function returnSwitchNepId(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_WORLDBOAT_SETNEPID,this.returnSwitchNepId);
         if(param1.data.success)
         {
            sendNotification(NoticeConst.WORLDBOAT_SETNEPID,param1.callbackParames[0]);
         }
      }
      
      public function buyPetFree(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BUY_CROSSSERVERBOAT_PET_FREE,this.reBuyPetFree);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BUY_CROSSSERVERBOAT_PET_FREE,new SocketCallback(NetConst.RE_BUY_CROSSSERVERBOAT_PET_FREE,[param1]));
      }
      
      private function reBuyPetFree(param1:SocketDataEvent) : void
      {
         var _loc2_:int = int((param1.callbackParames as Array)[0]);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_BUY_CROSSSERVERBOAT_PET_FREE,this.reBuyPetFree);
         MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc2_;
         ModuleData.crossServerPetIsFree = true;
         sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":Globalization.getString("crossServerPetFreeOpen.3"),
            "textFormat":TextFormatLib.format_0x00FF00_12px
         });
      }
   }
}

