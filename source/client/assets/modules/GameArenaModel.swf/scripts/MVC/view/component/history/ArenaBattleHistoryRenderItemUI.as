package MVC.view.component.history
{
   import MVC.model.ArenaMainDataProxy;
   import arenaConst.ArenaConst;
   import flash.events.MouseEvent;
   import flash.events.TextEvent;
   import flash.geom.Point;
   import flash.system.System;
   import flash.text.StyleSheet;
   import game.Environment;
   import game.clientTrace;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.Config;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import model.history.OneBattleHistoryModel;
   import util.Globalization;
   import util.HTMLForTextField;
   
   public class ArenaBattleHistoryRenderItemUI extends UISprite
   {
      
      private var _data:OneBattleHistoryModel;
      
      private var info:Label;
      
      private var battleInfo:Label;
      
      private var img:UISkin;
      
      private var uid:uint;
      
      private var lineEvent:TextEvent;
      
      public function ArenaBattleHistoryRenderItemUI()
      {
         super();
         this.addUI();
         this.setSize(100,20);
      }
      
      private function addUI() : void
      {
         if(this.battleInfo == null)
         {
            this.battleInfo = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
            this.battleInfo.x = 412;
            this.addChild(this.battleInfo);
         }
         if(!this.info)
         {
            this.info = new Label(" 挑战时时间 您挑战了 玩家名 您胜利了（或您失败了）排名变化[战报]+[复制战报]",TextFormatLib.format_0xFF0000_12px,[FilterLib.glow_0x272727]);
         }
         this.info.x = 25;
         if(!this.info.parent)
         {
            this.addChild(this.info);
         }
      }
      
      private function removeUI() : void
      {
      }
      
      private function getTimeDes(param1:String) : String
      {
         return HTMLForTextField.getFontTag(param1,65280,12,"宋体");
      }
      
      private function getAttackerDes(param1:String) : String
      {
         return HTMLForTextField.getFontTag(param1 + Globalization.getString("arena.18"),16772489,12,"宋体");
      }
      
      private function getDefenserDes(param1:String) : String
      {
         return HTMLForTextField.getFontTag(param1,16777215,12,"宋体");
      }
      
      private function getWinResultDes(param1:String) : String
      {
         return HTMLForTextField.getFontTag(param1,65280,12,"宋体");
      }
      
      private function getPaiMingLabelDes(param1:String) : String
      {
         return HTMLForTextField.getFontTag(param1,16772489,12,"宋体");
      }
      
      private function getPaiMingDes(param1:String) : String
      {
         return HTMLForTextField.getFontTag(param1,16759090,12,"宋体");
      }
      
      private function getFailResultDes(param1:String) : String
      {
         return HTMLForTextField.getFontTag(param1,16711680,12,"宋体");
      }
      
      public function get data() : OneBattleHistoryModel
      {
         return this._data;
      }
      
      public function set data(param1:OneBattleHistoryModel) : void
      {
         var _loc2_:String = null;
         this._data = param1;
         if(this._data == null)
         {
            this._data = new OneBattleHistoryModel();
            this._data.data = null;
         }
         var _loc3_:String = this.getTimeDes(this._data.timeString);
         if(this._data.isAttacker)
         {
            _loc3_ += this.getAttackerDes(Globalization.getString("arena.19"));
            this.uid = this.data.defendid;
            _loc2_ = HTMLForTextField.getHerfTag(this.data.defendName,"event:showInfo");
            _loc2_ = HTMLForTextField.getUnderlineTag(_loc2_);
            _loc3_ += this.getDefenserDes(_loc2_ + ",");
            this.img = UIManager.getUISkin("arrowboss");
         }
         else
         {
            this.uid = this.data.attackid;
            _loc2_ = HTMLForTextField.getHerfTag(this.data.attackName,"event:showInfo");
            _loc2_ = HTMLForTextField.getUnderlineTag(_loc2_);
            _loc3_ += this.getAttackerDes(_loc2_);
            _loc3_ += this.getDefenserDes(Globalization.getString("arena.19") + ",");
            this.img = UIManager.getUISkin("battleFieldShield");
         }
         if(this._data.result)
         {
            if(this._data.isAttacker)
            {
               _loc3_ += this.getWinResultDes(Globalization.getString("arena.20"));
               if(this.data.attackPostion > this.data.defendPostion)
               {
                  _loc3_ += this.getPaiMingLabelDes(Globalization.getString("arena.21"));
                  _loc3_ += this.getPaiMingDes(this.data.defendPostion.toString());
               }
               else
               {
                  _loc3_ += this.getPaiMingLabelDes(Globalization.getString("arena.22"));
               }
            }
            else
            {
               _loc3_ += this.getFailResultDes(Globalization.getString("arena.23"));
               if(this.data.attackPostion > this.data.defendPostion)
               {
                  _loc3_ += this.getPaiMingLabelDes(Globalization.getString("arena.24"));
                  _loc3_ += this.getPaiMingDes(this.data.attackPostion.toString());
               }
               else
               {
                  _loc3_ += this.getPaiMingLabelDes(Globalization.getString("arena.22"));
               }
            }
         }
         else
         {
            if(this._data.isAttacker)
            {
               _loc3_ += this.getFailResultDes(Globalization.getString("arena.25"));
            }
            else
            {
               _loc3_ += this.getWinResultDes(Globalization.getString("arena.20") + "!");
            }
            _loc3_ += this.getPaiMingLabelDes(Globalization.getString("arena.22"));
         }
         var _loc4_:StyleSheet = new StyleSheet();
         _loc4_.setStyle("a:hover",{
            "color":"#FF0000",
            "fontSize":"12"
         });
         _loc4_.setStyle("a:visited",{
            "color":"#990000",
            "fontSize":"12"
         });
         _loc4_.setStyle("a:active ",{
            "color":"#000000",
            "fontSize":"12"
         });
         this.info.styleSheet = _loc4_;
         this.info.htmlText = _loc3_;
         if(Boolean(this.img) && !this.img.parent)
         {
            this.addChild(this.img);
         }
         var _loc5_:StyleSheet = new StyleSheet();
         _loc5_.setStyle("a:link",{
            "color":"#FFB932",
            "fontSize":"12"
         });
         _loc5_.setStyle("a:hover",{
            "color":"#FF0000",
            "fontSize":"12"
         });
         _loc5_.setStyle("a:visited",{
            "color":"#990000",
            "fontSize":"12"
         });
         _loc5_.setStyle("a:active ",{
            "color":"#000000",
            "fontSize":"12"
         });
         _loc3_ = HTMLForTextField.getHerfTag(Globalization.getString("arena.26"),"event:playRecord");
         _loc3_ += HTMLForTextField.getHerfTag(Globalization.getString("arena.27"),"event:copy");
         this.battleInfo.htmlText = _loc3_;
         this.battleInfo.styleSheet = _loc5_;
         this.battleInfo.addEventListener(TextEvent.LINK,this.onPlayRecord);
         this.info.addEventListener(TextEvent.LINK,this.onShowInfo);
         this.info.addEventListener(MouseEvent.CLICK,this.onClickName);
      }
      
      protected function onClickName(param1:MouseEvent) : void
      {
         var _loc2_:Point = null;
         var _loc3_:uint = 0;
         if(this.lineEvent)
         {
            this.lineEvent = null;
            _loc2_ = this.info.localToGlobal(new Point(param1.localX,param1.localY));
            _loc3_ = uint(MainData.getInstance().userData.uid);
            if(_loc3_ != this.uid)
            {
               AppFacade.instance.sendNotification(ArenaConst.ARENA_SHOW_PLAYER_MENU,{
                  "uid":this.uid,
                  "position":_loc2_
               });
            }
         }
      }
      
      protected function onShowInfo(param1:TextEvent) : void
      {
         if(param1.text == "showInfo")
         {
            this.lineEvent = param1;
         }
      }
      
      private function onPlayRecord(param1:TextEvent) : void
      {
         var _loc3_:Object = null;
         var _loc4_:String = null;
         var _loc5_:String = null;
         param1.stopImmediatePropagation();
         var _loc2_:ArenaMainDataProxy = AppFacade.instance.retrieveProxy(ArenaMainDataProxy.NAME) as ArenaMainDataProxy;
         if(param1.text == "playRecord")
         {
            if(this._data)
            {
               AppFacade.instance.sendNotification(NoticeConst.CS_PLAY_BATTLE_RECORD,this._data.battleid);
            }
         }
         else
         {
            _loc3_ = Environment.loadingParams;
            if(Boolean(_loc3_) && _loc3_.hasOwnProperty("recordUrl"))
            {
               _loc4_ = _loc3_.recordUrl;
            }
            else
            {
               _loc4_ = "http://www.zuiyouxi.com/game/replay";
            }
            _loc5_ = _loc4_ + "?serverid=" + Config.serverID + "&bid=" + _loc2_.encryptNumber(this._data.battleid);
            System.setClipboard(_loc5_);
         }
         clientTrace(param1.text);
      }
   }
}

