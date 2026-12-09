package attackteam.mvc.proxy
{
   import attackteam.mvc.view.PrizeExchangeWin;
   import game.data.MainData;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import mx.utils.StringUtil;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class AttackGetPrizeProxy extends Proxy
   {
      
      public static const NAME:String = "AttackGetPrizeProxy";
      
      private var attackPrizeArr:Array = [];
      
      public function AttackGetPrizeProxy()
      {
         super(NAME);
      }
      
      public function getPrizeInfo() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BOATBATTLE_PRIZEINFO,this.infoRenturn);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BOATBATTLE_PRIZEINFO,new SocketCallback(NetConst.RE_BOATBATTLE_PRIZEINFO),"boatbattleshop");
      }
      
      public function getNum(param1:int) : int
      {
         var _loc3_:Object = null;
         var _loc2_:int = 0;
         for each(_loc3_ in this.attackPrizeArr)
         {
            if(_loc3_.exchangeId == param1)
            {
               return _loc3_.exchangeTimes;
            }
         }
         return _loc2_;
      }
      
      public function infoRenturn(param1:SocketDataEvent) : void
      {
         var _loc3_:* = undefined;
         var _loc4_:Boolean = false;
         var _loc5_:Object = null;
         var _loc6_:Object = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_BOATBATTLE_PRIZEINFO,this.infoRenturn);
         var _loc2_:Object = param1.data.exiteminfo;
         for(_loc3_ in _loc2_)
         {
            _loc4_ = false;
            for each(_loc5_ in this.attackPrizeArr)
            {
               if(_loc5_.exchangeId == _loc3_)
               {
                  _loc5_.exchangeTimes = _loc2_[_loc3_];
                  _loc4_ = true;
                  break;
               }
            }
            if(!_loc4_)
            {
               _loc6_ = {};
               _loc6_.exchangeId = _loc3_;
               _loc6_.exchangeTimes = _loc2_[_loc3_];
               this.attackPrizeArr.push(_loc6_);
            }
         }
         sendNotification(NoticeConst.SC_ATTACKGETPRIZEINFO,param1.data);
      }
      
      public function getHero(param1:Object) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BOATBATTLE_RECRUITHERO,this.infoRenturnHero);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BOATBATTLE_RECRUITHERO,new SocketCallback(NetConst.RE_BOATBATTLE_RECRUITHERO,[int(param1)]),int(param1));
      }
      
      public function infoRenturnHero(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_BOATBATTLE_RECRUITHERO,this.infoRenturnHero);
         if(param1.data == "ok")
         {
            _loc2_ = int(param1.callbackParames[0]);
            MainData.getInstance().tavernData.addHeroID2RecruitList(_loc2_);
            sendNotification(NoticeConst.SC_ATTACKGETHERO,_loc2_);
         }
      }
      
      public function exchangePrize(param1:*) : void
      {
         var _loc2_:Object = PrizeExchangeWin.getExchangeInfoByExchangeId(param1[0]);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_EXCHANGESHOP_EXITEM,this.retrunPrizeExchange);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_EXCHANGESHOP_EXITEM,new SocketCallback(NetConst.RE_EXCHANGESHOP_EXITEM,[_loc2_,param1[2]]),"boatbattleshop",param1[0],param1[2]);
      }
      
      public function retrunPrizeExchange(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:Object = null;
         var _loc4_:Object = null;
         var _loc5_:* = undefined;
         var _loc6_:Boolean = false;
         var _loc7_:Object = null;
         var _loc8_:String = null;
         var _loc9_:Item = null;
         var _loc10_:Object = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_EXCHANGESHOP_EXITEM,this.retrunPrizeExchange);
         if(param1.data == "noPoint")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("AttackTeamGroupUpMoudle.9"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            return;
         }
         if(param1.data == "noPrestige")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("AttackTeamGroupUpMoudle.10"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            return;
         }
         if(param1.data == "noLevel")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("AttackTeamGroupUpMoudle.11"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            return;
         }
         if(param1.data == "noExTimes")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("AttackTeamGroupUpMoudle.12"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            return;
         }
         _loc2_ = param1.callbackParames[0];
         _loc3_ = param1.callbackParames[1];
         sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":Globalization.getString("AttackTeamGroupUpMoudle.13"),
            "textFormat":TextFormatLib.format_0xFF0000_12px
         });
         _loc4_ = param1.data;
         for(_loc5_ in _loc4_)
         {
            _loc9_ = ItemFactory.creatItem(_loc4_[_loc5_]);
            MainData.getInstance().bagData.getBagByGridIndex(_loc5_).addGrid(_loc5_,_loc9_);
         }
         _loc6_ = false;
         for each(_loc7_ in this.attackPrizeArr)
         {
            if(_loc7_.exchangeId == _loc5_)
            {
               _loc7_.exchangeTimes += _loc3_;
               _loc6_ = true;
               break;
            }
         }
         if(!_loc6_)
         {
            _loc10_ = {};
            _loc10_.exchangeId = _loc2_.exchangeId;
            _loc10_.exchangeTimes = _loc3_;
            this.attackPrizeArr.push(_loc10_);
         }
         sendNotification(NoticeConst.SC_ATTACKEXCHANGEPRIZE,_loc2_.integral * int(_loc3_));
         _loc8_ = MessageReceive.getItemColorName(_loc2_.tempId);
         sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":StringUtil.substitute(Globalization.getString("activity.67"),_loc8_,_loc3_),
            "textFormat":TextFormatLib.format_0x00FF00_14px
         });
      }
   }
}

