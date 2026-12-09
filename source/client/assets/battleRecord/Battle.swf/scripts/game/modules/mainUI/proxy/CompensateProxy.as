package game.modules.mainUI.proxy
{
   import game.data.MainData;
   import game.items.ItemManager;
   import game.items.ItemQualityInfo;
   import game.items.framework.interfaces.IBasicInterface;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.manager.XmlManager;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.window.AlertWindow;
   import mx.utils.StringUtil;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   import util.ModelUtilities;
   import util.TextStyle;
   import util.time.TimeManager;
   
   public class CompensateProxy extends Proxy
   {
      
      public static const NAME:String = "CompensateProxy";
      
      private var _id:int;
      
      public var holidaysInfoNo:Boolean = true;
      
      public var depositPlanInit:Boolean = true;
      
      public var mergeServerConfig:XMLList;
      
      public var mergeServerInit:Boolean = true;
      
      public function CompensateProxy(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PAYBACK_CUR_AVAILABLE_PAY_BACKIDS,this.onCurAvailablePayBackIds);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PAYBACK_EXECUTE_ALL_PAY_BACK,this.onExecuteAllPayBack);
      }
      
      public function getMergerServerTimes() : void
      {
         this.mergeServerInit = false;
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_MERGESERVER_GET_TIMES,this._reMergerServerTimes);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_MERGESERVER_GET_TIMES,new SocketCallback(NetConst.RE_MERGESERVER_GET_TIMES));
      }
      
      private function _reMergerServerTimes(param1:SocketDataEvent) : void
      {
         var event:SocketDataEvent = param1;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_MERGESERVER_GET_TIMES,this._reMergerServerTimes);
         if(event.data != "err")
         {
            this.mergeServerConfig = XmlManager.hefu_activity.children().(@times == event.data);
            sendNotification(NoticeConst.MERGE_SERVER_CONFIG);
         }
      }
      
      public function onInit() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PAYBACK_CUR_AVAILABLE_PAY_BACKIDS,new SocketCallback(NetConst.RE_PAYBACK_CUR_AVAILABLE_PAY_BACKIDS));
      }
      
      public function onGetPayBack(param1:Array, param2:int) : void
      {
         this._id = param2;
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PAYBACK_EXECUTE_ALL_PAY_BACK,new SocketCallback(NetConst.RE_PAYBACK_EXECUTE_ALL_PAY_BACK),param1);
      }
      
      private function onExecuteAllPayBack(param1:SocketDataEvent) : void
      {
         var _loc2_:AlertWindow = null;
         var _loc7_:* = undefined;
         var _loc8_:String = null;
         var _loc9_:Object = null;
         var _loc10_:game.items.framework.items.Item = null;
         var _loc11_:int = 0;
         if(param1.data.ret_status != 1)
         {
            switch(param1.data.ret_status)
            {
               case 0:
                  _loc2_ = new AlertWindow(Globalization.getString("compensate.alert1"),null,true);
                  PopUpCenter.addPopUp("compenstate",_loc2_,true,true);
                  break;
               case -1:
                  _loc2_ = new AlertWindow(Globalization.getString("compensate.alert-1"),null,true);
                  PopUpCenter.addPopUp("compenstate",_loc2_,true,true);
                  break;
               case -2:
                  _loc2_ = new AlertWindow(Globalization.getString("compensate.alert-2"),null,true);
                  PopUpCenter.addPopUp("compenstate",_loc2_,true,true);
                  break;
               case -3:
                  _loc2_ = new AlertWindow(Globalization.getString("compensate.alert-3"),null,true);
                  PopUpCenter.addPopUp("compenstate",_loc2_,true,true);
            }
            if(this._id == 0)
            {
               this.facade.sendNotification(NoticeConst.SC_COMPENSATE_SHOW,false);
               return;
            }
            if(this._id == 1)
            {
               this.facade.sendNotification(NoticeConst.SC_ALLGIFT_SHOW,false);
               return;
            }
            if(this._id == 2)
            {
               this.facade.sendNotification(NoticeConst.SC_GUILD_ALLGIFT_SHOW,false);
               return;
            }
            if(this._id == 3)
            {
               this.facade.sendNotification(NoticeConst.SC_CROSSSERVER_ALLGIFT_SHOW,false);
            }
            if(this._id == 4)
            {
               this.facade.sendNotification(NoticeConst.SC_BESTALLGIFT_SHOW,false);
            }
         }
         if(MainData.getInstance().userData.available)
         {
            MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num + param1.data.belly;
            MainData.getInstance().userData.cur_execution = MainData.getInstance().userData.cur_execution + param1.data.execution;
            MainData.getInstance().userData.experience_num = MainData.getInstance().userData.experience_num + param1.data.experience;
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num + param1.data.gold;
            MainData.getInstance().userData.prestige_num = MainData.getInstance().userData.prestige_num + param1.data.prestige;
         }
         if(this._id == 0)
         {
            _loc8_ = Globalization.getString("compensate.general");
         }
         if(this._id == 1)
         {
            _loc8_ = Globalization.getString("allgift.1");
         }
         if(this._id == 2)
         {
            _loc8_ = Globalization.getString("ChallageGuildMatch.38");
         }
         if(this._id == 3)
         {
            _loc8_ = Globalization.getString("crossServerTeam.5");
         }
         if(this._id == 4)
         {
            _loc8_ = Globalization.getString("peakFightRank.28");
         }
         var _loc3_:String = "";
         _loc3_ += param1.data.belly != 0 ? StringUtil.substitute(Globalization.getString("compensate.general0"),param1.data.belly) + "、" : "";
         _loc3_ += param1.data.execution != 0 ? StringUtil.substitute(Globalization.getString("compensate.general1"),param1.data.execution) + "、" : "";
         _loc3_ += param1.data.experience != 0 ? StringUtil.substitute(Globalization.getString("compensate.general2"),param1.data.experience) + "、" : "";
         _loc3_ += param1.data.gold != 0 ? StringUtil.substitute(Globalization.getString("compensate.general3"),param1.data.gold) + "、" : "";
         _loc3_ += param1.data.prestige != 0 ? StringUtil.substitute(Globalization.getString("compensate.general4"),param1.data.prestige) + "、" : "";
         if(_loc3_.length != 0 && _loc3_.charAt(_loc3_.length - 1) == "、")
         {
            _loc3_ = _loc3_.substr(0,_loc3_.length - 1);
         }
         _loc8_ += _loc3_;
         var _loc4_:String = "";
         var _loc5_:Boolean = true;
         var _loc6_:Object = param1.data.baginfo;
         for(_loc7_ in _loc6_)
         {
            _loc9_ = _loc6_[_loc7_];
            _loc10_ = ItemFactory.creatItem(_loc9_);
            _loc11_ = MainData.getInstance().bagData.userBag.numItem(_loc10_.item_id);
            if(MainData.getInstance().bagData.available)
            {
               MainData.getInstance().bagData.setGridItem(_loc7_,_loc10_);
            }
            if(!_loc5_)
            {
               _loc4_ += "、";
            }
            _loc4_ += StringUtil.substitute(Globalization.getString("compensate.item"),_loc10_.name,_loc10_.item_num - _loc11_);
            _loc5_ = false;
         }
         if(_loc4_ != "")
         {
            _loc8_ += Globalization.getString("compensate.and") + _loc4_;
         }
         _loc2_ = new AlertWindow(_loc8_,null,true);
         PopUpCenter.addPopUp("compenstate",_loc2_,true,true);
         if(this._id == 0)
         {
            this.facade.sendNotification(NoticeConst.SC_COMPENSATE_SHOW,false);
         }
         if(this._id == 1)
         {
            this.facade.sendNotification(NoticeConst.SC_ALLGIFT_SHOW,false);
         }
         if(this._id == 2)
         {
            this.facade.sendNotification(NoticeConst.SC_GUILD_ALLGIFT_SHOW,false);
         }
         if(this._id == 3)
         {
            this.facade.sendNotification(NoticeConst.SC_CROSSSERVER_ALLGIFT_SHOW,false);
         }
         if(this._id == 4)
         {
            this.facade.sendNotification(NoticeConst.SC_BESTALLGIFT_SHOW,false);
         }
      }
      
      private function onCurAvailablePayBackIds(param1:SocketDataEvent) : void
      {
         var _loc2_:String = null;
         var _loc3_:Object = null;
         if(param1.data.length == 0)
         {
            this.facade.sendNotification(NoticeConst.SC_COMPENSATE_SHOW,false);
            this.facade.sendNotification(NoticeConst.SC_ALLGIFT_SHOW,false);
            this.facade.sendNotification(NoticeConst.SC_BESTALLGIFT_SHOW,false);
         }
         else
         {
            for(_loc2_ in param1.data)
            {
               _loc3_ = param1.data[_loc2_];
               if(_loc3_.type == 0)
               {
                  this.facade.sendNotification(NoticeConst.SC_COMPENSATE_SHOW,_loc2_);
               }
               if(_loc3_.type == 1)
               {
                  this.facade.sendNotification(NoticeConst.SC_ALLGIFT_SHOW,_loc2_);
               }
               if(_loc3_.type == 2)
               {
                  this.facade.sendNotification(NoticeConst.SC_GUILD_ALLGIFT_SHOW,_loc2_);
               }
               if(_loc3_.type == 3)
               {
                  this.facade.sendNotification(NoticeConst.SC_CROSSSERVER_ALLGIFT_SHOW,_loc2_);
               }
               if(_loc3_.type == 4)
               {
                  this.facade.sendNotification(NoticeConst.SC_BESTALLGIFT_SHOW,_loc2_);
               }
            }
         }
      }
      
      public function getMergeServerRedress() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_MERGESERVER_GET_COMPENSATION,this._okMergeServerRedress);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_MERGESERVER_GET_COMPENSATION,new SocketCallback(NetConst.RE_MERGESERVER_GET_COMPENSATION));
      }
      
      private function _okMergeServerRedress(param1:SocketDataEvent) : void
      {
         var _setRewardContent:Function;
         var _rewardContent:String = null;
         var content:String = null;
         var key:* = undefined;
         var itemBag:game.items.framework.items.Item = null;
         var IItem:IBasicInterface = null;
         var event:SocketDataEvent = param1;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_MERGESERVER_GET_COMPENSATION,this._okMergeServerRedress);
         if(!(event.data is Array))
         {
            _setRewardContent = function(param1:String):void
            {
               if(_rewardContent == "")
               {
                  _rewardContent = param1;
               }
               else
               {
                  _rewardContent += "，" + param1;
               }
            };
            if(MainData.getInstance().userData.available)
            {
               MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num + event.data.gold;
               MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num + event.data.belly;
               MainData.getInstance().userData.prestige_num = MainData.getInstance().userData.prestige_num + event.data.prestige;
               MainData.getInstance().userData.cur_execution = MainData.getInstance().userData.cur_execution + event.data.execution;
               MainData.getInstance().userData.experience_num = MainData.getInstance().userData.experience_num + event.data.experience;
               if(event.data.green)
               {
                  MainData.getInstance().userData._greenSoul = MainData.getInstance().userData._greenSoul + event.data.green;
               }
               if(event.data.soul)
               {
                  MainData.getInstance().userData._purpleSoul = MainData.getInstance().userData._purpleSoul + event.data.soul;
               }
               if(event.data.seasoul)
               {
                  MainData.getInstance().seaSoulData.seaSoulNum = MainData.getInstance().seaSoulData.seaSoulNum + event.data.seasoul;
               }
               if(event.data.bag)
               {
                  for(key in event.data.bag)
                  {
                     itemBag = ItemFactory.creatItem(event.data.bag[key]);
                     MainData.getInstance().bagData.getBagByGridIndex(key).addGrid(key,itemBag);
                  }
               }
            }
            _rewardContent = "";
            if(event.data.gold)
            {
               content = Globalization.getString("Globalization.171") + "*<font color=\'#00FF00\'>" + event.data.gold + "</font>";
               _setRewardContent(content);
            }
            if(event.data.belly)
            {
               content = Globalization.getString("Globalization.170") + "*<font color=\'#00FF00\'>" + event.data.belly + "</font>";
               _setRewardContent(content);
            }
            if(event.data.experience)
            {
               content = Globalization.getString("Globalization.174") + "*<font color=\'#00FF00\'>" + event.data.experience + "</font>";
               _setRewardContent(content);
            }
            if(event.data.prestige)
            {
               content = Globalization.getString("Globalization.173") + "*<font color=\'#00FF00\'>" + event.data.prestige + "</font>";
               _setRewardContent(content);
            }
            if(event.data.execution)
            {
               content = Globalization.getString("Globalization.xingdongli") + "*<font color=\'#00FF00\'>" + event.data.execution + "</font>";
               _setRewardContent(content);
            }
            if(event.data.elements)
            {
               content = Globalization.getString("abysscopy.24") + "*<font color=\'#00FF00\'>" + event.data.elements + "</font>";
               _setRewardContent(content);
            }
            if(event.data.soul)
            {
               content = Globalization.getString("herosoultransfer.37") + "*<font color=\'#00FF00\'>" + event.data.soul + "</font>";
               _setRewardContent(content);
            }
            if(event.data.green)
            {
               content = Globalization.getString("useItemLvHun.1") + "*<font color=\'#00FF00\'>" + event.data.green + "</font>";
               _setRewardContent(content);
            }
            if(event.data.seasoul)
            {
               content = Globalization.getString("infoMc.85") + "*<font color=\'#00FF00\'>" + event.data.seasoul + "</font>";
               _setRewardContent(content);
            }
            if(event.data.demoevl)
            {
               content = Globalization.getString("finestrength.7") + "*<font color=\'#00FF00\'>" + event.data.demoevl + "</font>";
               _setRewardContent(content);
            }
            if(event.data.strongworld)
            {
               content = Globalization.getString("StrongWorldPoint.1") + "*<font color=\'#00FF00\'>" + event.data.strongworld + "</font>";
               _setRewardContent(content);
            }
            if(event.data.items)
            {
               for(key in event.data.items)
               {
                  IItem = ItemManager.getInstance().getItemTemplate(key);
                  content = "<font color=\'" + MessageReceive.parseColor(ItemQualityInfo.getQualityColor(IItem.quality)) + "\'>" + IItem.name + "</font>" + "*<font color=\'#00FF00\'>" + event.data.items[key] + "</font>";
                  _setRewardContent(content);
               }
            }
            _rewardContent += "\r\n<font color=\'#FF0000\'>" + Globalization.getString("MergeServerRedress.1") + "</font>";
            sendNotification(NoticeConst.MERGE_SERVER_REDRESS,_rewardContent);
         }
      }
      
      public function getDepositPlanInfo() : void
      {
         this.depositPlanInit = false;
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_DEPOSIT_PLAN_GET_INFO,this._reDepositPlanInfo);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_DEPOSIT_PLAN_GET_INFO,new SocketCallback(NetConst.RE_DEPOSIT_PLAN_GET_INFO));
      }
      
      private function _reDepositPlanInfo(param1:SocketDataEvent) : void
      {
         var nowTime:Number = NaN;
         var effect:Boolean = false;
         var key:String = null;
         var order:Object = null;
         var node:XML = null;
         var returnArray:Array = null;
         var len:int = 0;
         var returnGold:Vector.<Vector.<Number>> = null;
         var j:int = 0;
         var nextReturnTime:Number = NaN;
         var event:SocketDataEvent = param1;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_DEPOSIT_PLAN_GET_INFO,this._reDepositPlanInfo);
         if(event.data)
         {
            nowTime = TimeManager.getInstance().getTime();
            for(key in event.data)
            {
               order = event.data[key];
               node = XmlManager.foundation.foundation.(@id == order.id)[0];
               returnArray = String(node.attribute("return")).split(TextStyle.CHAR_COMMA);
               len = int(returnArray.length);
               if(order.reward < len)
               {
                  returnGold = new Vector.<Vector.<Number>>(len,true);
                  j = 0;
                  while(j < len)
                  {
                     returnGold[j] = Vector.<Number>(String(returnArray[j]).split(TextStyle.CHAR_VERTICAL_BARS));
                     j++;
                  }
                  nextReturnTime = order.time * 1000 + returnGold[order.reward][0] * 86400000;
                  if(nowTime >= nextReturnTime)
                  {
                     effect = true;
                     break;
                  }
               }
            }
            sendNotification(NoticeConst.DEPOSIT_PLAN_ENTER_BTN_EFFECT,effect);
            sendNotification(NoticeConst.DEPOSIT_PLAN_RETURN_ENTER_BTN,true);
         }
      }
      
      public function getHolidaysInfo() : void
      {
         this.holidaysInfoNo = false;
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_REWARD_GET_HOLIDAYS_INFO,this._reHolidaysInfo);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_REWARD_GET_HOLIDAYS_INFO,new SocketCallback(NetConst.RE_REWARD_GET_HOLIDAYS_INFO));
      }
      
      private function _reHolidaysInfo(param1:SocketDataEvent) : void
      {
         var _loc2_:XMLList = null;
         var _loc3_:XML = null;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc7_:* = 0;
         var _loc8_:Array = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_REWARD_GET_HOLIDAYS_INFO,this._reHolidaysInfo);
         if(Boolean(param1.data) && !(param1.data is String))
         {
            _loc2_ = XmlManager.summer_online_prize.children();
            _loc6_ = TimeManager.getInstance().getTime();
            _loc7_ = int(_loc2_.length() - 1);
            while(_loc7_ > -1)
            {
               _loc3_ = _loc2_[_loc7_];
               _loc4_ = ModelUtilities.timeStringToNumber(String(_loc3_.@startTime));
               _loc5_ = ModelUtilities.timeStringToNumber(String(_loc3_.@closeTime));
               if(_loc6_ > _loc4_ && _loc6_ < _loc5_)
               {
                  break;
               }
               _loc7_--;
            }
            _loc8_ = String(_loc3_.@prize).split(TextStyle.CHAR_COMMA);
            if(param1.data.va_rewardInfo.length < _loc8_.length)
            {
               sendNotification(NoticeConst.SUMMER_HOLIDAY_ONLINE_EFFECT);
            }
         }
      }
   }
}

