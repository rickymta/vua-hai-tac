package card.view
{
   import com.hurlant.crypto.Crypto;
   import flash.events.TextEvent;
   import flash.system.System;
   import game.Environment;
   import game.data.battle.BattleStringRequetDataOfCard;
   import game.manager.UIManager;
   import game.modules.card.manager.CardManager;
   import game.modules.card.manager.GamesterStates;
   import game.modules.card.proxys.CardProxy;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.Core;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.input.TextArea;
   import mmo.ui.control.tab.TabPane;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class BattleInfo extends UISprite
   {
      
      public var infoArea:TextArea;
      
      public var battleArea:TextArea;
      
      private var infoTxtList:Array = [];
      
      private var battleTxtList:Array = [];
      
      public function BattleInfo()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("black_bg5");
         _loc1_.width = 220;
         _loc1_.height = 135;
         this.addChild(_loc1_);
         var _loc2_:UISkin = UIManager.getUISkin("tab_bg");
         _loc2_.x = 0;
         _loc2_.y = 10;
         _loc2_.width = 210;
         this.addChild(_loc2_);
         var _loc3_:TabPane = new TabPane([Globalization.getString("copy.72"),Globalization.getString("teamwar.5")],0,65);
         _loc3_.x = 10;
         _loc3_.y = 27;
         this.addChild(_loc3_);
         this.infoArea = new TextArea("",212,98,TextFormatLib.format_0xFFED89_12px);
         this.infoArea.y = 5;
         this.infoArea.x = -4;
         this.infoArea.htmlText = "";
         this.infoArea.enabled = false;
         this.infoArea.textFilters = [FilterLib.glow_0x272727];
         this.infoArea.addEventListener(TextEvent.LINK,this.onLinkHandler);
         this.infoArea.visibleBG = false;
         _loc3_.addToTab(this.infoArea,0);
         this.battleArea = new TextArea("",212,98,TextFormatLib.format_0xFFED89_12px);
         this.battleArea.y = 5;
         this.battleArea.x = -4;
         this.battleArea.htmlText = "";
         this.battleArea.enabled = false;
         this.battleArea.textFilters = [FilterLib.glow_0x272727];
         this.battleArea.addEventListener(TextEvent.LINK,this.onLinkHandler);
         this.battleArea.visibleBG = false;
         _loc3_.addToTab(this.battleArea,1);
      }
      
      public function addInfoText(param1:Number, param2:String) : void
      {
         this.infoTxtList.push([param1,param2]);
         var _loc3_:int = int(this.infoTxtList.length);
         var _loc4_:String = "";
         var _loc5_:* = int(_loc3_ - 1);
         while(_loc5_ >= 0)
         {
            _loc4_ += this.getTimeString(this.infoTxtList[_loc5_][0]) + this.infoTxtList[_loc5_][1] + "\n";
            _loc5_--;
         }
         this.infoArea.htmlText = _loc4_;
      }
      
      public function addBattleText(param1:Number, param2:String, param3:int, param4:Boolean) : void
      {
         this.battleTxtList.push([param1,param2,param3,param4]);
         var _loc5_:String = "";
         if(param4)
         {
            _loc5_ += "<font color=\'#00ff00\'>" + Globalization.getString("card.50") + "</font>";
         }
         else
         {
            _loc5_ += "<font color=\'#ff0000\'>" + Globalization.getString("card.51") + "</font>";
         }
         _loc5_ += "  <font color=\'#ffb932\'><a href=\'event:battleReplay." + param3 + "\'>" + Globalization.getString("copy.71") + "</a></font>";
         _loc5_ = _loc5_ + ("  <font color=\'#ffb932\'><a href=\'event:copy." + param3 + "\'>" + Globalization.getString("arena.27") + "</a></font>");
         this.addInfoText(param1,param2 + _loc5_);
         var _loc6_:int = int(this.battleTxtList.length);
         _loc5_ = "";
         var _loc7_:* = int(_loc6_ - 1);
         while(_loc7_ >= 0)
         {
            _loc5_ += this.getTimeString(this.battleTxtList[_loc7_][0]) + this.battleTxtList[_loc7_][1];
            if(Boolean(this.battleTxtList[_loc7_][3]))
            {
               _loc5_ += "<font color=\'#00ff00\'>" + Globalization.getString("card.50") + "</font>";
            }
            else
            {
               _loc5_ += "<font color=\'#ff0000\'>" + Globalization.getString("card.51") + "</font>";
            }
            _loc5_ += "  <font color=\'#ffb932\'><a href=\'event:battleReplay." + this.battleTxtList[_loc7_][2] + "\'>" + Globalization.getString("copy.71") + "</a></font>";
            _loc5_ = _loc5_ + ("  <font color=\'#ffb932\'><a href=\'event:copy." + this.battleTxtList[_loc7_][2] + "\'>" + Globalization.getString("arena.27") + "</a></font>\n");
            _loc7_--;
         }
         this.battleArea.htmlText = _loc5_;
      }
      
      private function onLinkHandler(param1:TextEvent) : void
      {
         var _loc2_:BattleStringRequetDataOfCard = null;
         var _loc3_:CardProxy = null;
         var _loc4_:Object = null;
         var _loc5_:String = null;
         var _loc6_:String = null;
         if(String(param1.text).indexOf("battleReplay") != -1)
         {
            if(CardManager.getInstance().myself.currentState == GamesterStates.PREPARE || CardManager.getInstance().myself.currentState == GamesterStates.BEGIN)
            {
               return;
            }
            _loc2_ = new BattleStringRequetDataOfCard();
            _loc2_.id = String(param1.text).substring(13);
            _loc2_.serverid = Core.cardServer;
            _loc2_.showJumpBattleButton = true;
            _loc3_ = AppFacade.instance.retrieveProxy(CardProxy.NAME) as CardProxy;
            _loc2_.selfLeaderName = _loc3_.getTeamNames(int(_loc2_.id))[0];
            _loc2_.armyLeaderName = _loc3_.getTeamNames(int(_loc2_.id))[1];
            AppFacade.instance.sendNotification(NoticeConst.CS_PLAY_CARD_BATTLE,_loc2_);
         }
         else if(String(param1.text).indexOf("copy") != -1)
         {
            _loc4_ = Environment.loadingParams;
            if((Boolean(_loc4_)) && _loc4_.hasOwnProperty("recordUrl"))
            {
               _loc5_ = _loc4_.recordUrl;
            }
            else
            {
               _loc5_ = "http://www.zuiyouxi.com/game/replay";
            }
            _loc6_ = _loc5_ + "?serverid=" + Core.cardServer + "&bid=" + Crypto.encryptNumber(int(String(param1.text).substring(5)));
            System.setClipboard(_loc6_);
         }
      }
      
      public function getTimeString(param1:Number) : String
      {
         var _loc2_:Number = TimeManager.getInstance().getTime() / 1000;
         var _loc3_:Number = _loc2_ - param1;
         var _loc4_:String = "<font color=\'#00ff00\'>";
         if(_loc3_ >> 0 == 0)
         {
            _loc3_ = 1;
         }
         if(_loc3_ < 60)
         {
            _loc4_ += StringUtil.substitute(Globalization.getString("card.56"),int(_loc3_));
         }
         else if(_loc3_ >= 60 && _loc3_ < 60 * 60)
         {
            _loc4_ += StringUtil.substitute(Globalization.getString("card.55"),int(_loc3_ / 60));
         }
         else if(_loc3_ >= 60 * 60 && _loc3_ < 24 * 60 * 60)
         {
            _loc4_ += StringUtil.substitute(Globalization.getString("card.54"),int(_loc3_ / (60 * 60)));
         }
         else if(_loc3_ >= 24 * 60 * 60 && _loc3_ < 30 * 24 * 60 * 60)
         {
            _loc4_ += StringUtil.substitute(Globalization.getString("card.53"),int(_loc3_ / (60 * 60 * 24)));
         }
         else
         {
            _loc4_ += Globalization.getString("card.52");
         }
         return _loc4_ + "</font>";
      }
   }
}

