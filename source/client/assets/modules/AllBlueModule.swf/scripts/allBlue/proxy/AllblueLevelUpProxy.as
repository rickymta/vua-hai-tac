package allBlue.proxy
{
   import allBlue.dataManager.AllBlueManager;
   import game.data.MainData;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.modules.donateItem.manager.DonateItemManager;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import mx.utils.StringUtil;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class AllblueLevelUpProxy extends Proxy
   {
      
      public static const NAME:String = "allBlue.mediator.AllblueLevelUpProxy";
      
      private var _curLevel:int;
      
      private var _curPoint:int;
      
      private var _surplusGoldNum:int;
      
      private var _surplusItemNum:int;
      
      private var _surplusFishingNum:int;
      
      private var _surplusItemBuyNum:int;
      
      public function AllblueLevelUpProxy(param1:Object = null)
      {
         super(NAME,param1);
      }
      
      override public function onRegister() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GET_ALLBLUE_LEVELINFO,this.getAllblueLevelInfoBack);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_ALLBLUE_DONATE_GOLD,this.donateByGoldBack);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_ALLBLUE_DONATE_ITEM,this.donateByItemBack);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_ALLBLUE_UPGRADE_CATCHFISH,this.fishingBack);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_ALLBLUE_DONATE_ITEM_BUY,this.buyDonateItemBack);
      }
      
      override public function onRemove() : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GET_ALLBLUE_LEVELINFO,this.getAllblueLevelInfoBack);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_ALLBLUE_DONATE_GOLD,this.donateByGoldBack);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_ALLBLUE_DONATE_ITEM,this.donateByItemBack);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_ALLBLUE_UPGRADE_CATCHFISH,this.fishingBack);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_ALLBLUE_DONATE_ITEM_BUY,this.buyDonateItemBack);
      }
      
      private function handlerPoint(param1:int) : Boolean
      {
         var _loc2_:int = this._curLevel;
         this._curLevel = param1;
         if(_loc2_ != this._curLevel)
         {
            return true;
         }
         return false;
      }
      
      public function getLevelInfo() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GET_ALLBLUE_LEVELINFO,new SocketCallback(NetConst.RE_GET_ALLBLUE_LEVELINFO));
      }
      
      private function getAllblueLevelInfoBack(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         if(param1.error == "ok")
         {
            _loc2_ = param1.data;
            this._curLevel = _loc2_.level;
            this._curPoint = _loc2_.points;
            this._surplusGoldNum = _loc2_.donate_gold_times;
            this._surplusItemNum = _loc2_.donate_item_times;
            this._surplusFishingNum = _loc2_.fishing_times;
            this._surplusItemBuyNum = _loc2_.donate_item_buy_times;
            sendNotification(NoticeConst.SC_GET_ALLBLUE_LEVELINFO);
         }
      }
      
      public function donateByGold(param1:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_ALLBLUE_DONATE_GOLD,new SocketCallback(NetConst.RE_ALLBLUE_DONATE_GOLD,[param1]),param1);
      }
      
      private function donateByGoldBack(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:Object = null;
         var _loc5_:Boolean = false;
         var _loc6_:int = 0;
         if(param1.error == "ok")
         {
            _loc2_ = int(param1.callbackParames[0]);
            _loc3_ = AllBlueManager.instance.getDoanteByGold() * _loc2_;
            _loc4_ = param1.data;
            _loc5_ = this.handlerPoint(_loc4_.level);
            _loc6_ = int(_loc4_.addPoints);
            this._curPoint = _loc4_.points;
            this._surplusGoldNum = _loc4_.donate_gold_times;
            sendNotification(NoticeConst.SC_ALLBLUE_DONATE_GOLD,_loc5_);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("AllBlue.52"),_loc6_),
               "textFormat":TextFormatLib.format_0xFFFFFF_14px
            });
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc3_;
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("AllBlue.37"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
      
      public function donateByItem(param1:Array) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_ALLBLUE_DONATE_ITEM,new SocketCallback(NetConst.RE_ALLBLUE_DONATE_ITEM),param1);
      }
      
      private function donateByItemBack(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:Object = null;
         var _loc4_:* = undefined;
         var _loc5_:Boolean = false;
         var _loc6_:int = 0;
         var _loc7_:Item = null;
         if(param1.error == "ok")
         {
            _loc2_ = param1.data;
            _loc3_ = _loc2_.baginfo;
            for(_loc4_ in _loc3_)
            {
               _loc7_ = ItemFactory.creatItem(_loc3_[_loc4_]);
               MainData.getInstance().bagData.setGridItem(_loc4_,_loc7_);
            }
            _loc5_ = this.handlerPoint(_loc2_.level);
            _loc6_ = int(_loc2_.addPoints);
            this._curPoint = _loc2_.points;
            this._surplusItemNum = _loc2_.donate_item_times;
            sendNotification(NoticeConst.SC_ALLBLUE_DONATE_ITEM,_loc5_);
            sendNotification(NoticeConst.SC_ALLBLUE_DONATE_ITEM_NUM,{
               "surplusNum":this._surplusItemNum,
               "level":this._curLevel
            });
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("AllBlue.52"),_loc6_),
               "textFormat":TextFormatLib.format_0xFFFFFF_14px
            });
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("AllBlue.37"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
      
      public function upgradeCatchFish(param1:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_ALLBLUE_UPGRADE_CATCHFISH,new SocketCallback(NetConst.RE_ALLBLUE_UPGRADE_CATCHFISH,[param1]),param1);
      }
      
      private function fishingBack(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Object = null;
         var _loc4_:Boolean = false;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         if(param1.error == "ok")
         {
            _loc2_ = int(param1.callbackParames[0]);
            if(_loc2_ == 3)
            {
               _loc6_ = AllBlueManager.instance.getGoldWinner();
               MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc6_;
            }
            else
            {
               _loc7_ = AllBlueManager.instance.getFishingGameNeedBelly(_loc2_);
               MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num - _loc7_;
            }
            _loc3_ = param1.data;
            _loc4_ = this.handlerPoint(_loc3_.level);
            _loc5_ = int(_loc3_.addPoints);
            this._curPoint = _loc3_.points;
            this._surplusFishingNum = _loc3_.fishing_times;
            sendNotification(NoticeConst.SC_ALLBLUE_DONATE_ITEM,_loc4_);
            sendNotification(NoticeConst.SC_ALLBLUE_FISHING_GAME,{
               "type":_loc2_,
               "getPoint":_loc5_,
               "result":_loc3_.ret
            });
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("AllBlue.46"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
      
      public function donateBuyItemTimes(param1:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_ALLBLUE_DONATE_ITEM_BUY,new SocketCallback(NetConst.RE_ALLBLUE_DONATE_ITEM_BUY,[param1]),param1);
      }
      
      private function buyDonateItemBack(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         if(param1.error == "ok")
         {
            _loc2_ = param1.data;
            this._surplusItemBuyNum = _loc2_.donate_item_buy_times;
            this._surplusItemNum = _loc2_.donate_item_times;
            _loc3_ = int(param1.callbackParames[0]);
            _loc4_ = int(DonateItemManager.getAddItemCost());
            _loc5_ = _loc4_ * _loc3_;
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc5_;
            sendNotification(NoticeConst.SC_ALLBLUE_DONATE_ITEM_BUY,this._surplusItemBuyNum);
            sendNotification(NoticeConst.SC_ALLBLUE_DONATE_ITEM_NUM,this._surplusItemNum);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("AllBlue.65"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
      
      public function get curPoint() : int
      {
         return this._curPoint;
      }
      
      public function get surplusGoldNum() : int
      {
         return this._surplusGoldNum;
      }
      
      public function get surplusItemNum() : int
      {
         return this._surplusItemNum;
      }
      
      public function get surplusFishingNum() : int
      {
         return this._surplusFishingNum;
      }
      
      public function get surplusItemBuyNum() : int
      {
         return this._surplusItemBuyNum;
      }
      
      public function get curLevel() : int
      {
         return this._curLevel;
      }
   }
}

