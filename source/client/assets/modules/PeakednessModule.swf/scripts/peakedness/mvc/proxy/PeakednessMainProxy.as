package peakedness.mvc.proxy
{
   import flash.utils.Dictionary;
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
   import org.puremvc.as3.patterns.proxy.Proxy;
   import peakedness.mvc.view.win.FormationBattleSlot;
   import util.Globalization;
   
   public class PeakednessMainProxy extends Proxy
   {
      
      public static const NAME:String = "peakedness.mvc.proxy.PeakednessMainProxy";
      
      public var monsterIDs:Dictionary;
      
      public function PeakednessMainProxy(param1:Object = null)
      {
         super(NAME,param1);
         this.monsterIDs = new Dictionary();
      }
      
      override public function onRemove() : void
      {
         this.monsterIDs = null;
      }
      
      public function buyChallengeTimes(param1:Object) : void
      {
         var _loc2_:int = int(param1.challenge_num_bought);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PEAKEDNESS_MAIN_BUYCHALLENGETIMES,this.onBuyChallengeTimesCallBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PEAKEDNESS_MAIN_BUYCHALLENGETIMES,new SocketCallback(NetConst.RE_PEAKEDNESS_MAIN_BUYCHALLENGETIMES,[_loc2_]));
      }
      
      private function onBuyChallengeTimesCallBack(param1:SocketDataEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:int = 0;
         var _loc4_:XMLList = null;
         var _loc5_:Array = null;
         var _loc6_:int = 0;
         if(param1.error == "ok")
         {
            _loc2_ = Boolean(param1.data);
            _loc3_ = int(param1.callbackParames[0]);
            if(_loc2_)
            {
               _loc4_ = XmlManager.mountain_challengeXml.mountain_challenge;
               _loc5_ = String(_loc4_[0].@ChallengeNumCost).split(",");
               _loc3_ = Math.min(_loc5_.length - 1,_loc3_);
               _loc6_ = int(_loc5_[_loc3_].split("|")[1]);
               MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc6_;
               BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PEAKEDNESS_MAIN_BUYCHALLENGETIMES,this.onBuyChallengeTimesCallBack);
               sendNotification(NoticeConst.SC_PEAKEDNESS_MAIN_BUYCHALLENGETIMES,_loc2_);
            }
         }
      }
      
      public function doBattle(param1:Object) : void
      {
         var _loc3_:String = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc2_:Array = [];
         for(_loc3_ in param1.formation)
         {
            if(((param1.formation as Dictionary)[_loc3_] as FormationBattleSlot).hero)
            {
               _loc6_ = int(((param1.formation as Dictionary)[_loc3_] as FormationBattleSlot).hero.hid);
               _loc2_.push(_loc6_);
            }
            else
            {
               _loc2_.push(0);
            }
         }
         _loc4_ = param1.type + 1;
         _loc5_ = int(param1.difficult);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PEAKEDNESS_MAIN_DOBATTLE,this.onDoBattleCallBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PEAKEDNESS_MAIN_DOBATTLE,new SocketCallback(NetConst.RE_PEAKEDNESS_MAIN_DOBATTLE),_loc4_,_loc5_,_loc2_);
      }
      
      private function onDoBattleCallBack(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PEAKEDNESS_MAIN_DOBATTLE,this.onDoBattleCallBack);
         if(param1.error == "ok")
         {
            _loc2_ = param1.data;
            sendNotification(NoticeConst.SC_PEAKEDNESS_MAIN_DOBATTLE,_loc2_);
         }
      }
      
      public function getCheckPointInfo(param1:Object) : void
      {
         var _loc2_:int = int(param1.type);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PEAKEDNESS_MAIN_GETCHECKPOINTINFO,this.onGetCheckPointInfoCallBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PEAKEDNESS_MAIN_GETCHECKPOINTINFO,new SocketCallback(NetConst.RE_PEAKEDNESS_MAIN_GETCHECKPOINTINFO,[_loc2_]),_loc2_ + 1);
      }
      
      private function onGetCheckPointInfoCallBack(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         if(param1.error == "ok")
         {
            BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PEAKEDNESS_MAIN_DOBATTLE,this.onDoBattleCallBack);
            _loc2_ = param1.data;
            _loc2_.level = param1.callbackParames[0];
            BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PEAKEDNESS_MAIN_GETCHECKPOINTINFO,this.onGetCheckPointInfoCallBack);
            sendNotification(NoticeConst.SC_PEAKEDNESS_MAIN_GETCHECKPOINTINFO,_loc2_);
         }
      }
      
      public function getCommonBattleReward(param1:Object) : void
      {
         var _loc2_:int = int(param1.type);
         var _loc3_:int = int(param1.difficult);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PEAKEDNESS_MAIN_GETCOMMONBATTLEREWARD,this.onGetCommonBattleRewardCallBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PEAKEDNESS_MAIN_GETCOMMONBATTLEREWARD,new SocketCallback(NetConst.RE_PEAKEDNESS_MAIN_GETCOMMONBATTLEREWARD,[_loc3_,_loc2_]),_loc2_ + 1);
      }
      
      private function onGetCommonBattleRewardCallBack(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:String = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:* = undefined;
         var _loc7_:Item = null;
         var _loc8_:int = 0;
         var _loc9_:Item = null;
         if(param1.error == "ok")
         {
            _loc2_ = param1.data;
            _loc3_ = "";
            _loc4_ = int(param1.callbackParames[0]);
            _loc5_ = int(param1.callbackParames[1]);
            for(_loc6_ in _loc2_)
            {
               if(_loc2_[_loc6_].item_template_id)
               {
                  _loc7_ = MainData.getInstance().bagData.getGridItem(_loc6_);
                  _loc8_ = 0;
                  if(_loc7_)
                  {
                     _loc8_ = int(_loc7_.item_num);
                  }
                  _loc9_ = ItemFactory.creatItem(_loc2_[_loc6_]);
                  _loc3_ += MessageReceive.getItemColorName(_loc2_[_loc6_].item_template_id) + "*" + (_loc2_[_loc6_].item_num - _loc8_) + "，";
                  MainData.getInstance().bagData.setGridItem(_loc6_,_loc9_);
               }
            }
            _loc3_ = _loc3_.slice(0,_loc3_.length - 1);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("peakedness.60"),_loc3_),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PEAKEDNESS_MAIN_GETCOMMONBATTLEREWARD,this.onGetCommonBattleRewardCallBack);
            sendNotification(NoticeConst.SC_PEAKEDNESS_MAIN_GETCOMMONBATTLEREWARD,{"level":_loc5_});
         }
      }
      
      public function getGoldBattleReward(param1:Object) : void
      {
         var _loc2_:int = int(param1.type);
         var _loc3_:int = int(param1.difficult);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PEAKEDNESS_MAIN_GETGOLDBATTLEREWARD,this.onGetGoldBattleRewardCallBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PEAKEDNESS_MAIN_GETGOLDBATTLEREWARD,new SocketCallback(NetConst.RE_PEAKEDNESS_MAIN_GETGOLDBATTLEREWARD,[_loc3_,_loc2_]),_loc2_ + 1);
      }
      
      private function onGetGoldBattleRewardCallBack(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:String = null;
         var _loc6_:* = undefined;
         var _loc7_:XMLList = null;
         var _loc8_:Array = null;
         var _loc9_:int = 0;
         var _loc10_:Item = null;
         var _loc11_:int = 0;
         var _loc12_:Item = null;
         if(param1.error == "ok")
         {
            _loc2_ = param1.data;
            _loc3_ = int(param1.callbackParames[0]);
            _loc4_ = int(param1.callbackParames[1]);
            _loc5_ = "";
            for(_loc6_ in _loc2_)
            {
               if(_loc2_[_loc6_].item_template_id)
               {
                  _loc10_ = MainData.getInstance().bagData.getGridItem(_loc6_);
                  _loc11_ = 0;
                  if(_loc10_)
                  {
                     _loc11_ = int(_loc10_.item_num);
                  }
                  _loc12_ = ItemFactory.creatItem(_loc2_[_loc6_]);
                  _loc5_ += MessageReceive.getItemColorName(_loc2_[_loc6_].item_template_id) + "*" + (_loc2_[_loc6_].item_num - _loc11_) + "，";
                  MainData.getInstance().bagData.setGridItem(_loc6_,_loc12_);
               }
            }
            _loc5_ = _loc5_.slice(0,_loc5_.length - 1);
            _loc7_ = XmlManager.mountain_challengeXml.mountain_challenge;
            _loc8_ = String(_loc7_[0].@goldlRewordCost).split(",");
            _loc9_ = int(_loc8_[_loc4_].split("|")[_loc3_ - 1]);
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc9_;
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("peakedness.60"),_loc5_),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PEAKEDNESS_MAIN_GETGOLDBATTLEREWARD,this.onGetGoldBattleRewardCallBack);
            sendNotification(NoticeConst.SC_PEAKEDNESS_MAIN_GETGOLDBATTLEREWARD,{"level":_loc4_});
         }
      }
      
      public function getInfo(param1:Object) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PEAKEDNESS_MAIN_GETINFO,this.onGetInfoCallBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PEAKEDNESS_MAIN_GETINFO,new SocketCallback(NetConst.RE_PEAKEDNESS_MAIN_GETINFO));
      }
      
      private function onGetInfoCallBack(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         if(param1.error == "ok")
         {
            _loc2_ = param1.data;
            setData(_loc2_);
            BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PEAKEDNESS_MAIN_GETINFO,this.onGetInfoCallBack);
            sendNotification(NoticeConst.SC_PEAKEDNESS_MAIN_GETINFO,_loc2_);
         }
      }
      
      public function isHasFormation() : Boolean
      {
         var _loc1_:Object = null;
         var _loc2_:Object = null;
         if(data)
         {
            _loc1_ = data.va_info["formation"];
            for each(_loc2_ in _loc1_)
            {
               if(_loc2_ != 0)
               {
                  return true;
               }
            }
         }
         return false;
      }
      
      public function reset(param1:Object) : void
      {
         this.monsterIDs = null;
         this.monsterIDs = new Dictionary();
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PEAKEDNESS_MAIN_RESET,this.onResetCallBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PEAKEDNESS_MAIN_RESET,new SocketCallback(NetConst.RE_PEAKEDNESS_MAIN_RESET));
      }
      
      private function onResetCallBack(param1:SocketDataEvent) : void
      {
         var _loc2_:Boolean = false;
         if(param1.error == "ok")
         {
            _loc2_ = Boolean(param1.data);
            if(_loc2_)
            {
               BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PEAKEDNESS_MAIN_RESET,this.onResetCallBack);
               sendNotification(NoticeConst.SC_PEAKEDNESS_MAIN_RESET,_loc2_);
            }
         }
      }
   }
}

