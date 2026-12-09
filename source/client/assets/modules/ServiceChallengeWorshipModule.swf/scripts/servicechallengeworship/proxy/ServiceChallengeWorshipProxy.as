package servicechallengeworship.proxy
{
   import flash.geom.Point;
   import game.data.MainData;
   import game.data.battle.BattleModuleParams;
   import game.data.user.UserData;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.manager.XmlManager;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mx.utils.StringUtil;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import servicechallengeworship.util.ServiceChallengeWorshipUtil;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class ServiceChallengeWorshipProxy extends Proxy
   {
      
      public static var NAME:String = "ServiceChallengeWorshipProxy";
      
      private var user:UserData;
      
      private var testCount:int = 0;
      
      public function ServiceChallengeWorshipProxy(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         this.user = MainData.getInstance().userData;
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_SERVICEOLYMPIC_GETTEMPLEINFO,this.onResponseGetTempleInfo);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_SERVICEOLYMPIC_LEAVEMSG,this.onResponseLeaveMsg);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_SERVICEOLYMPIC_GETWORSHIPUSERS,this.onResponseGetWorshipUsers);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_SERVICEOLYMPIC_WORSHIP,this.onResponseWorship);
      }
      
      private function onResponseGetTempleInfo(param1:SocketDataEvent) : void
      {
         sendNotification(NoticeConst.SC_SERVICEOLYMPIC_GETTEMPLEINFO,param1.data);
      }
      
      private function onResponseLeaveMsg(param1:SocketDataEvent) : void
      {
         var _loc2_:Point = null;
         if(param1.data == "err")
         {
            _loc2_ = new Point(Core.stgW >> 1,Core.stgH >> 1);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("servicechallengeworship.21"),
               "point":_loc2_
            });
            return;
         }
         sendNotification(NoticeConst.SC_SERVICEOLYMPIC_LEAVEMSG,{
            "index":param1.callbackParames[0],
            "msg":param1.callbackParames[1]
         });
      }
      
      private function onResponseGetWorshipUsers(param1:SocketDataEvent) : void
      {
         sendNotification(NoticeConst.SC_SERVICEOLYMPIC_GETWORSHIPUSERS,param1.data);
      }
      
      private function onResponseWorship(param1:SocketDataEvent) : void
      {
         var np:Point = null;
         var xml:XML = null;
         var alertText:String = null;
         var bagInfo:Object = null;
         var key:* = undefined;
         var item:Object = null;
         var it:Item = null;
         var data:SocketDataEvent = param1;
         np = new Point(Core.stgW >> 1,Core.stgH >> 1);
         MainData.getInstance().serviceChallengeData.worship_time = TimeManager.getInstance().getTime();
         xml = XmlManager.worship.worship.(@id == data.callbackParames[0])[0];
         alertText = StringUtil.substitute(Globalization.getString("servicechallengeworship.22"),ServiceChallengeWorshipUtil.costLabelAtTip(null,data.callbackParames[0],"、"),ServiceChallengeWorshipUtil.addLabelAtTop(null,data.callbackParames[0]," ",0));
         np.x = data.callbackParames[1] - 40;
         np.y = data.callbackParames[2] - 80;
         sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":alertText,
            "point":np
         });
         ServiceChallengeWorshipUtil.subValues(data.callbackParames[0],0);
         bagInfo = data.data;
         if(bagInfo)
         {
            for(key in bagInfo)
            {
               item = bagInfo[key];
               it = ItemFactory.creatItem(item);
               if(MainData.getInstance().bagData.available)
               {
                  MainData.getInstance().bagData.setGridItem(key,it);
               }
            }
         }
         this.user.belly_num;
         sendNotification(NoticeConst.SC_SERVICEOLYMPIC_WORSHIP,data.data);
      }
      
      public function getTempleInfo() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_SERVICEOLYMPIC_GETTEMPLEINFO,new SocketCallback(NetConst.RE_SERVICEOLYMPIC_GETTEMPLEINFO));
      }
      
      public function leaveMsg(param1:int, param2:String) : void
      {
         var _loc3_:Point = null;
         if(param2 == "")
         {
            _loc3_ = new Point(Core.stgW >> 1,Core.stgH >> 1);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("servicechallengeworship.23"),
               "point":_loc3_
            });
            return;
         }
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_SERVICEOLYMPIC_LEAVEMSG,new SocketCallback(NetConst.RE_SERVICEOLYMPIC_LEAVEMSG,[param1,param2]),param2);
      }
      
      public function getWorshipUsers() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_SERVICEOLYMPIC_GETWORSHIPUSERS,new SocketCallback(NetConst.RE_SERVICEOLYMPIC_GETWORSHIPUSERS));
      }
      
      public function worship(param1:int, param2:int, param3:int) : void
      {
         var xml:XML;
         var alertText:String = null;
         var np:Point = null;
         var msg:String = null;
         var type:int = param1;
         var x:int = param2;
         var y:int = param3;
         alertText = ServiceChallengeWorshipUtil.ifEnough(type);
         if(alertText != null)
         {
            np = new Point(Core.stgW >> 1,Core.stgH >> 1);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":alertText,
               "point":np
            });
            return;
         }
         xml = XmlManager.worship.worship.(@id == type)[0];
         if(xml.@costGold.toString() != "" && int(xml.@costGold.toString()) != 0)
         {
            msg = StringUtil.substitute(Globalization.getString("servicechallengeworship.32"),xml.@costGold.toString());
            PopUpCenter.confirmWin(msg,function():void
            {
               BabelTimeSocket.getInstance().sendMessage(NetConst.CS_SERVICEOLYMPIC_WORSHIP,new SocketCallback(NetConst.RE_SERVICEOLYMPIC_WORSHIP,[type,x,y]),type);
            },null,0,true);
            return;
         }
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_SERVICEOLYMPIC_WORSHIP,new SocketCallback(NetConst.RE_SERVICEOLYMPIC_WORSHIP,[type,x,y]),type);
      }
      
      public function getWorshipPerdayInfo() : void
      {
      }
      
      override public function onRemove() : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_SERVICEOLYMPIC_GETTEMPLEINFO,this.onResponseGetTempleInfo);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_SERVICEOLYMPIC_LEAVEMSG,this.onResponseLeaveMsg);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_SERVICEOLYMPIC_GETWORSHIPUSERS,this.onResponseGetWorshipUsers);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_SERVICEOLYMPIC_WORSHIP,this.onResponseWorship);
      }
      
      public function fightChampGetInfo() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GETCHAMP_INFO,this.reFightChampGetInfo);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GETCHAMP_INFO,new SocketCallback(NetConst.RE_GETCHAMP_INFO));
      }
      
      private function reFightChampGetInfo(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GETCHAMP_INFO,this.reFightChampGetInfo);
         if(param1.data)
         {
            sendNotification(NoticeConst.SC_FIGHT_GETCHAMPINFO,param1.data);
         }
      }
      
      public function fightChampGetInfoFirst(param1:Boolean = false) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GETCHAMP_INFO,this.reFightChampGetInfoFirst);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GETCHAMP_INFO,new SocketCallback(NetConst.RE_GETCHAMP_INFO,[param1]));
      }
      
      private function reFightChampGetInfoFirst(param1:SocketDataEvent) : void
      {
         var _loc2_:Boolean = Boolean((param1.callbackParames as Array)[0]);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GETCHAMP_INFO,this.reFightChampGetInfoFirst);
         if(param1.data)
         {
            if(_loc2_)
            {
               sendNotification(NoticeConst.CS_SEND_LOOKCHAMP_FORMATION,param1.data);
            }
            else
            {
               sendNotification(NoticeConst.SC_GET_FIGHT_CHAMPINFO,param1.data);
            }
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("peeknessFight.36"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
      
      public function fightChampGetWinAward(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_FIGHTCHAMP_GETAWARD,this.reFightChampGetWinAward);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_FIGHTCHAMP_GETAWARD,new SocketCallback(NetConst.RE_FIGHTCHAMP_GETAWARD,[param1]));
      }
      
      private function reFightChampGetWinAward(param1:SocketDataEvent) : void
      {
         var prizeId:int;
         var prizeXml:XML = null;
         var lv:int = 0;
         var rewardStr:String = null;
         var getItemArr:Array = null;
         var itemStr:String = null;
         var bagInfo:Object = null;
         var key:* = undefined;
         var tempId:int = 0;
         var num:int = 0;
         var itemColorName:String = null;
         var item:Item = null;
         var e:SocketDataEvent = param1;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_FIGHTCHAMP_GETAWARD,this.reFightChampGetWinAward);
         prizeId = int((e.callbackParames as Array)[0]);
         if(e.data)
         {
            prizeXml = XmlManager.getXml("leitai_jiangli").children().(@ID == prizeId)[0];
            lv = int(MainData.getInstance().groupData.roleModle.level);
            rewardStr = Globalization.getString("equipment.11");
            if(int(prizeXml.@reward_belly) != 0)
            {
               rewardStr += StringUtil.substitute(Globalization.getString("sign.5"),lv * int(prizeXml.@reward_belly)) + "\n";
               MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num + lv * int(prizeXml.@reward_belly);
            }
            if(int(prizeXml.@reward_experience) != 0)
            {
               rewardStr += StringUtil.substitute(Globalization.getString("sign.6"),lv * int(prizeXml.@reward_experience)) + "\n";
               MainData.getInstance().userData.experience_num = MainData.getInstance().userData.experience_num + lv * int(prizeXml.@reward_experience);
            }
            if(int(prizeXml.@reward_gold) != 0)
            {
               rewardStr += StringUtil.substitute(Globalization.getString("sign.7"),int(prizeXml.@reward_gold)) + "\n";
               MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num + int(prizeXml.@reward_gold);
            }
            if(int(prizeXml.@reward_prestige) != 0)
            {
               rewardStr += StringUtil.substitute(Globalization.getString("sign.11"),int(prizeXml.@reward_prestige)) + "\n";
               MainData.getInstance().userData.prestige_num = MainData.getInstance().userData.prestige_num + int(prizeXml.@reward_prestige);
            }
            if(int(prizeXml.@reward_execution) != 0)
            {
               rewardStr += StringUtil.substitute(Globalization.getString("sign.8"),int(prizeXml.@reward_execution)) + "\n";
               MainData.getInstance().userData.cur_execution = MainData.getInstance().userData.cur_execution + int(prizeXml.@reward_execution);
            }
            if(int(prizeXml.@reward_soul) != 0)
            {
               rewardStr += StringUtil.substitute(Globalization.getString("activity.64"),int(prizeXml.@reward_soul)) + "\n";
               MainData.getInstance().userData._blueSoul = MainData.getInstance().userData._blueSoul + int(prizeXml.@reward_soul);
            }
            if(int(prizeXml.@reward_honour) != 0)
            {
               rewardStr += StringUtil.substitute(Globalization.getString("activity.65"),int(prizeXml.@reward_honour)) + "\n";
            }
            if(prizeXml.@reward_items != "")
            {
               getItemArr = prizeXml.@reward_items.split(",");
               for each(itemStr in getItemArr)
               {
                  tempId = int(itemStr.split("|")[0]);
                  num = int(itemStr.split("|")[1]);
                  itemColorName = MessageReceive.getItemColorName(tempId);
                  rewardStr += StringUtil.substitute(Globalization.getString("ServiceChallenge.80"),itemColorName,num) + "\n";
               }
               bagInfo = e.data;
               for(key in bagInfo)
               {
                  item = ItemFactory.creatItem(bagInfo[key]);
                  MainData.getInstance().bagData.getBagByGridIndex(key).addGrid(key,item);
               }
            }
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":rewardStr,
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            sendNotification(NoticeConst.SC_TOGETFIGHTCHAMP_AWARD);
         }
      }
      
      public function fightChampStart() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_FIGHTCHAMP_START,this.reFightChampStart);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_FIGHTCHAMP_START,new SocketCallback(NetConst.RE_FIGHTCHAMP_START));
      }
      
      private function reFightChampStart(param1:SocketDataEvent) : void
      {
         var _loc2_:BattleModuleParams = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_FIGHTCHAMP_START,this.reFightChampStart);
         if(param1.data)
         {
            _loc2_ = new BattleModuleParams();
            _loc2_.battleString = param1.data;
            _loc2_.isChallenged = true;
            sendNotification(NoticeConst.ENTER_BATTLE,param1.data);
         }
      }
   }
}

