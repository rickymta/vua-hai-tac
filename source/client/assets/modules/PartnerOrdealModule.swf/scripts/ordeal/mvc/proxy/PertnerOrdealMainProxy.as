package ordeal.mvc.proxy
{
   import game.data.MainData;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.manager.XmlManager;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import mx.utils.StringUtil;
   import ordeal.mvc.data.LevelInfo;
   import ordeal.mvc.data.PertnerInfo;
   import ordeal.mvc.data.RewardData;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class PertnerOrdealMainProxy extends Proxy
   {
      
      public static const NAME:String = "ordeal.mvc.proxy.PertnerOrdealMainProxy";
      
      public function PertnerOrdealMainProxy(param1:Object = null)
      {
         super(NAME,param1);
      }
      
      public function getDailyGift() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PERTNERORDEAL_PARTNERTRIAL_FETCHDAILYPRIZE,this.onGetDailyGiftCallBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PERTNERORDEAL_PARTNERTRIAL_FETCHDAILYPRIZE,new SocketCallback(NetConst.RE_PERTNERORDEAL_PARTNERTRIAL_FETCHDAILYPRIZE));
      }
      
      private function onGetDailyGiftCallBack(param1:SocketDataEvent) : void
      {
         var pertnerData:PertnerInfo = null;
         var data:Object = null;
         var itemName:String = null;
         var star:int = 0;
         var list:Array = null;
         var reward:RewardData = null;
         var j:int = 0;
         var idStr:String = null;
         var xml:XML = null;
         var goldArr:Array = null;
         var challenge_num_bought:int = 0;
         var gold:int = 0;
         var grid:* = undefined;
         var bagData:Item = null;
         var num:int = 0;
         var curItem:Item = null;
         var e:SocketDataEvent = param1;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PERTNERORDEAL_PARTNERTRIAL_FETCHDAILYPRIZE,this.onResetLevelCallBack);
         if(e.error == "ok")
         {
            pertnerData = new PertnerInfo(e.data.userInfo);
            LevelInfo.getInstance().pertnerData = pertnerData;
            data = e.data.bagInfo;
            itemName = "";
            star = LevelInfo.getInstance().pertnerData.star;
            list = LevelInfo.getInstance().bossStarRewards;
            j = 0;
            while(j < list.length)
            {
               reward = list[j];
               if(star <= reward.index && star >= 1)
               {
                  break;
               }
               j++;
            }
            idStr = reward.id;
            xml = XmlManager.pertner_reward.mountain_second_reward.(@id == idStr)[0];
            goldArr = String(xml.@goldCost).split("|");
            challenge_num_bought = pertnerData.dailyGoldReset - 1;
            challenge_num_bought = Math.min(goldArr.length - 1,challenge_num_bought);
            challenge_num_bought = Math.max(0,challenge_num_bought);
            gold = int(goldArr[challenge_num_bought]);
            if(pertnerData.dailyGoldReset > 0)
            {
               MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - gold;
            }
            if(reward.bellyNum > 0)
            {
               itemName += StringUtil.substitute(Globalization.getString("peakedness.60"),StringUtil.substitute(Globalization.getString("pertnerOrdeal.10"),reward.bellyNum) + "\n");
               MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num + reward.bellyNum;
            }
            if(reward.trialNum > 0)
            {
               itemName += StringUtil.substitute(Globalization.getString("peakedness.60"),StringUtil.substitute(Globalization.getString("pertnerOrdeal.11"),reward.trialNum) + "\n");
            }
            for(grid in data)
            {
               if(data[grid].item_template_id)
               {
                  bagData = MainData.getInstance().bagData.getGridItem(grid);
                  num = 0;
                  if(bagData)
                  {
                     num = int(bagData.item_num);
                  }
                  curItem = ItemFactory.creatItem(data[grid]);
                  itemName += StringUtil.substitute(Globalization.getString("peakedness.60"),MessageReceive.getItemColorName(data[grid].item_template_id) + "*" + (data[grid].item_num - num) + "\n");
                  MainData.getInstance().bagData.setGridItem(grid,curItem);
               }
            }
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":itemName,
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            sendNotification(NoticeConst.SC_PERTNERORDEAL_GETDAILYGIFT);
         }
      }
      
      public function resetLevel(param1:Object) : void
      {
         var _loc2_:int = int(param1) + 1;
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PERTNERORDEAL_PARTNERTRIAL_RESETCHECKPOINT,this.onResetLevelCallBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PERTNERORDEAL_PARTNERTRIAL_RESETCHECKPOINT,new SocketCallback(NetConst.RE_PERTNERORDEAL_PARTNERTRIAL_RESETCHECKPOINT,[_loc2_]),_loc2_);
      }
      
      private function onResetLevelCallBack(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:PertnerInfo = null;
         var _loc4_:int = 0;
         var _loc5_:XMLList = null;
         var _loc6_:Array = null;
         var _loc7_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PERTNERORDEAL_PARTNERTRIAL_RESETCHECKPOINT,this.onResetLevelCallBack);
         if(param1.error == "ok")
         {
            _loc2_ = param1.callbackParames[0] - 1;
            _loc3_ = new PertnerInfo(param1.data);
            LevelInfo.getInstance().pertnerData = _loc3_;
            _loc4_ = _loc3_.goldReset - 1;
            _loc5_ = XmlManager.pertner_challenge.mountain_second_challenge;
            _loc6_ = String(_loc5_[0].@resetCost).split(",");
            _loc4_ = Math.min(_loc6_.length - 1,_loc4_);
            _loc4_ = Math.max(0,_loc4_);
            _loc7_ = int(_loc6_[_loc4_].split("|")[1]);
            if(_loc3_.goldReset > 0)
            {
               MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc7_;
            }
            sendNotification(NoticeConst.SC_PERTNERORDEAL_LEVEL_INIT,{"level":_loc2_});
         }
      }
      
      public function initLevel(param1:Object) : void
      {
      }
      
      public function initMain(param1:Boolean) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PERTNERORDEAL_PARTNERTRIAL_GETINFO,this.onGetInfoCallBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PERTNERORDEAL_PARTNERTRIAL_GETINFO,new SocketCallback(NetConst.RE_PERTNERORDEAL_PARTNERTRIAL_GETINFO,[param1]));
      }
      
      private function onGetInfoCallBack(param1:SocketDataEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:PertnerInfo = null;
         var _loc4_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PERTNERORDEAL_PARTNERTRIAL_GETINFO,this.onGetInfoCallBack);
         if(param1.error == "ok")
         {
            _loc2_ = Boolean(param1.callbackParames[0]);
            _loc3_ = new PertnerInfo(param1.data);
            LevelInfo.getInstance().pertnerData = _loc3_;
            _loc4_ = LevelInfo.getInstance().level;
            sendNotification(NoticeConst.SC_PERTNERORDEAL_MAIN_INIT,{
               "socketData":_loc3_,
               "isFight":_loc2_
            });
         }
      }
   }
}

