package ServiceChallengeGuildWorship.proxy
{
   import game.data.MainData;
   import game.data.group.HeroDetailData;
   import game.items.framework.items.ItemFactory;
   import game.manager.XmlManager;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import mx.utils.StringUtil;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class CrossServiceChallengeGuildWorshipProxy extends Proxy
   {
      
      public static const NAME:String = "CrossServiceChallengeGuildWorshipProxy";
      
      public function CrossServiceChallengeGuildWorshipProxy(param1:String = null, param2:Object = null)
      {
         super(NAME,param2);
      }
      
      public function changeLeave(param1:Object) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_CROSSTEAM_LEAVEMSG,this.leaveInfo);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_CROSSTEAM_LEAVEMSG,new SocketCallback(NetConst.RE_CROSSTEAM_LEAVEMSG,[param1]),param1[0]);
      }
      
      public function leaveInfo(param1:SocketDataEvent) : void
      {
         var _loc2_:String = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_CROSSTEAM_LEAVEMSG,this.leaveInfo);
         if(param1.data == "ok")
         {
            _loc2_ = param1.callbackParames[0][0];
            sendNotification(NoticeConst.SC_CROSSTEAM_WORSHIPCHANGELEAVE,[_loc2_]);
         }
         else if(param1.data == "err_trie")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("ChallageGuildMatch.40"),
               "textFormat":TextFormatLib.red_12px
            });
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("ChallageGuildMatch.28"),
               "textFormat":TextFormatLib.red_12px
            });
         }
      }
      
      public function getWordshipInfo() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_CROSSTEAM_GETTEMPLEINFO,this.wordshipInfo);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_CROSSTEAM_GETTEMPLEINFO,new SocketCallback(NetConst.RE_CROSSTEAM_GETTEMPLEINFO));
      }
      
      public function wordshipInfo(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_CROSSTEAM_GETTEMPLEINFO,this.wordshipInfo);
         sendNotification(NoticeConst.SC_CROSSTEAM_WORSHIPGETINFO,param1.data);
      }
      
      public function wordshipFeel() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_CROSSTEAM_GETWORSHIPUSERS,this.wordshipFeelInfo);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_CROSSTEAM_GETWORSHIPUSERS,new SocketCallback(NetConst.RE_CROSSTEAM_GETWORSHIPUSERS));
      }
      
      public function wordshipFeelInfo(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_CROSSTEAM_GETWORSHIPUSERS,this.wordshipFeelInfo);
         sendNotification(NoticeConst.SC_CROSSTEAM_WORSHIPADDFEEL,param1.data);
      }
      
      public function worshipGuest(param1:Object) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_CROSSTEAM_WORSHIP,this.returnGuest);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_CROSSTEAM_WORSHIP,new SocketCallback(NetConst.RE_CROSSTEAM_WORSHIP,[param1.type]),param1.type);
      }
      
      public function returnGuest(param1:SocketDataEvent) : void
      {
         var type:int = 0;
         var xml:XML = null;
         var level:int = 0;
         var tip:String = null;
         var key:* = undefined;
         var itemnum:int = 0;
         var e:SocketDataEvent = param1;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_CROSSTEAM_WORSHIP,this.returnGuest);
         if(e.error == "ok")
         {
            MainData.getInstance().teamChallengeData.worship_time = TimeManager.getInstance().getTime();
            type = int(e.callbackParames[0]);
            xml = XmlManager.groupWorship.groupWorship.(@id == type)[0];
            level = int(MainData.getInstance().groupData.roleModle.level);
            tip = "";
            if(xml.@costBellyBase.toString() != "" && int(xml.@costBellyBase.toString()) != 0)
            {
               tip += StringUtil.substitute(Globalization.getString("ChallageGuildMatch.29"),xml.@costBellyBase);
               MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num - int(xml.@costBellyBase.toString());
            }
            if(xml.@costGold.toString() != "" && int(xml.@costGold.toString()) != 0)
            {
               tip += StringUtil.substitute(Globalization.getString("ChallageGuildMatch.30"),xml.@costGold);
               MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - int(xml.@costGold.toString());
            }
            if(xml.@addBellyBase.toString() != "" && int(xml.@addBellyBase.toString()) != 0)
            {
               tip += StringUtil.substitute("\n" + Globalization.getString("ChallageGuildMatch.31"),this.addBelly(int(xml.@addBellyBase),0));
               MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num + this.addBelly(int(xml.@addBellyBase),0);
            }
            if(xml.@addPrestige.toString() != "" && int(xml.@addPrestige.toString()) != 0)
            {
               tip += StringUtil.substitute("\n" + Globalization.getString("ChallageGuildMatch.32"),xml.@addPrestige);
               MainData.getInstance().userData.prestige_num = MainData.getInstance().userData.prestige_num + int(xml.@addPrestige.toString());
            }
            if(xml.@addExperience.toString() != "" && int(xml.@addExperience.toString()) != 0)
            {
               tip += StringUtil.substitute("\n" + Globalization.getString("ChallageGuildMatch.33"),this.addExperience(int(xml.@addExperience),0));
               MainData.getInstance().userData.experience_num = MainData.getInstance().userData.experience_num + this.addExperience(int(xml.@addExperience),0);
            }
            for(key in e.data)
            {
               itemnum = int(MainData.getInstance().bagData.userBag.numItem(e.data[key].item_id));
               MainData.getInstance().bagData.setGridItem(key,ItemFactory.creatItem(e.data[key]));
               tip += "\n" + MainData.getInstance().bagData.userBag.getGridByIndex(key).name + "*" + String(e.data[key].item_num - itemnum);
            }
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":tip,
               "textFormat":TextFormatLib.format_0x00FF00_14px,
               "runTime":4
            });
            this.wordshipFeel();
         }
      }
      
      private function addBelly(param1:int, param2:int = 0) : int
      {
         var _loc3_:HeroDetailData = MainData.getInstance().groupData.roleModle;
         if(param2 == 0)
         {
            param2 = int(_loc3_.level);
         }
         return param1 * param2;
      }
      
      private function addExperience(param1:int, param2:int = 0) : int
      {
         if(param2 == 0)
         {
            param2 = int(MainData.getInstance().groupData.roleModle.level);
         }
         return param1 * param2;
      }
   }
}

