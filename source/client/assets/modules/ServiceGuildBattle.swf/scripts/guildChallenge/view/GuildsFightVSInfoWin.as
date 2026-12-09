package guildChallenge.view
{
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import guildChallenge.proxy.GuildChallengeProxy;
   import guildChallenge.proxy.GuildFightInfo;
   import guildChallenge.view.ui.FightResultInfoPane;
   import guildChallenge.view.ui.VSInfoPane;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.tab.TabButton;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.utils.Guid;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.createLabel;
   
   public class GuildsFightVSInfoWin extends PopUpWindow
   {
      
      public static const NAME:String = "guildChallenge.view.GuildsFightVSInfoWin";
      
      private var _data:Object;
      
      private var txt_desc:Label;
      
      private var btn_1:TabButton;
      
      private var btn_2:TabButton;
      
      private var btn_3:TabButton;
      
      private var btn_4:TabButton;
      
      private var btn_5:TabButton;
      
      private var box:UISprite;
      
      private var _index:int = -1;
      
      private var txt_server1:Label;
      
      private var txt_guild1:Label;
      
      private var txt_leftNum1:Label;
      
      private var txt_server2:Label;
      
      private var txt_guild2:Label;
      
      private var txt_leftNum2:Label;
      
      private var guild1:Number;
      
      private var guild2:Number;
      
      public function GuildsFightVSInfoWin(param1:UISkin = null, param2:Boolean = true)
      {
         super(514,405,param1,param2);
         isLive = false;
         var _loc3_:UISkin = UIManager.getUISkin("tab_bg");
         pane.addChild(_loc3_);
         _loc3_.x = -1;
         _loc3_.y = 5;
         _loc3_.width = 500;
         _loc3_ = UIManager.getUISkin("text_bg");
         _loc3_.setSize(500,57);
         _loc3_.y = 27;
         pane.addChild(_loc3_);
         this.txt_server1 = createLabel("",22,29,164,pane,"center",TextFormatLib.format_0xFFF600_12px,[FilterLib.glow_0x272727]);
         this.txt_guild1 = createLabel("",22,47,164,pane,"center",TextFormatLib.format_0xFFFFFF_12px,[FilterLib.glow_0x272727]);
         this.txt_leftNum1 = createLabel("",22,65,164,pane,"center",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         _loc3_ = UIManager.getUISkin("guildWar_vs");
         _loc3_.x = 220;
         _loc3_.y = 40;
         pane.addChild(_loc3_);
         this.txt_desc = createLabel("",165,65,160,pane,"center");
         this.txt_server2 = createLabel("",286,29,164,pane,"center",TextFormatLib.format_0xFFF600_12px,[FilterLib.glow_0x272727]);
         this.txt_guild2 = createLabel("",286,47,164,pane,"center",TextFormatLib.format_0xFFFFFF_12px,[FilterLib.glow_0x272727]);
         this.txt_leftNum2 = createLabel("",286,65,164,pane,"center",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         var _loc4_:String = Guid.getUID();
         this.btn_1 = new TabButton(Globalization.getString("guildService.22"),UIManager.getMultiUISkin("tab_up"),_loc4_);
         this.btn_1.x = 4;
         this.btn_1.y = -4;
         this.btn_1.offsetY = 6;
         this.btn_1.name = "1";
         pane.addChild(this.btn_1);
         this.btn_2 = new TabButton(Globalization.getString("guildService.23"),UIManager.getMultiUISkin("tab_up"),_loc4_);
         this.btn_2.x = 102;
         this.btn_2.y = -4;
         this.btn_2.offsetY = 6;
         this.btn_2.name = "2";
         pane.addChild(this.btn_2);
         this.btn_3 = new TabButton(Globalization.getString("guildService.24"),UIManager.getMultiUISkin("tab_up"),_loc4_);
         this.btn_3.x = 200;
         this.btn_3.y = -4;
         this.btn_3.offsetY = 6;
         this.btn_3.name = "3";
         pane.addChild(this.btn_3);
         this.btn_4 = new TabButton(Globalization.getString("guildService.25"),UIManager.getMultiUISkin("tab_up"),_loc4_);
         this.btn_4.x = 298;
         this.btn_4.y = -4;
         this.btn_4.offsetY = 6;
         this.btn_4.name = "4";
         pane.addChild(this.btn_4);
         this.btn_5 = new TabButton(Globalization.getString("guildService.26"),UIManager.getMultiUISkin("tab_up"),_loc4_);
         this.btn_5.x = 396;
         this.btn_5.y = -4;
         this.btn_5.offsetY = 6;
         this.btn_5.name = "5";
         pane.addChild(this.btn_5);
         this.btn_1.width = this.btn_2.width = this.btn_3.width = this.btn_4.width = this.btn_5.width = 90;
         this.box = new UISprite();
         this.box.y = 90;
         pane.addChild(this.box);
         this.btn_1.addEventListener(MouseEvent.CLICK,this.changeBtnHandler);
         this.btn_2.addEventListener(MouseEvent.CLICK,this.changeBtnHandler);
         this.btn_3.addEventListener(MouseEvent.CLICK,this.changeBtnHandler);
         this.btn_4.addEventListener(MouseEvent.CLICK,this.changeBtnHandler);
         this.btn_5.addEventListener(MouseEvent.CLICK,this.changeBtnHandler);
      }
      
      private function changeBtnHandler(param1:MouseEvent) : void
      {
         var _loc3_:UISprite = null;
         var _loc5_:Object = null;
         if(this._index == int(param1.currentTarget.name) - 1)
         {
            return;
         }
         var _loc2_:int = int(param1.currentTarget.name) - 1;
         if(!this._data.replay_ids[_loc2_] && !this._data.curState)
         {
            TabButton(param1.currentTarget).isCheck = false;
            this["btn_" + int(this._index + 1)].isCheck = true;
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("guildService.32"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         this._index = _loc2_;
         clearAllChild(this.box);
         var _loc4_:GuildChallengeProxy = GuildChallengeProxy(AppFacade.instance.retrieveProxy(GuildChallengeProxy.NAME));
         if(this._data.replay_ids[this._index])
         {
            this.txt_desc.text = Globalization.getString("guildService.8");
            _loc5_ = _loc4_.getRecordByID(this._data.replay_ids[this._index]);
            if(!_loc5_)
            {
               AppFacade.instance.sendNotification(NoticeConst.CS_GUILDSERVICEWAR_GETRECORD,{
                  "replay":this._data.replay_ids[this._index],
                  "type":0
               });
            }
            else
            {
               _loc3_ = new FightResultInfoPane(_loc5_[0] == this.guild1,_loc5_[1]);
               _loc5_ && (_loc3_);
            }
         }
         else
         {
            this.txt_desc.text = Globalization.getString("guildService.9");
            _loc3_ = new VSInfoPane(this._data.last_players_01[this._index - this._data.replay_ids.length],this._data.last_players_02[this._index - this._data.replay_ids.length]);
         }
         _loc3_ && this.box.addChild(_loc3_);
      }
      
      override public function show(param1:Object) : void
      {
         super.show(param1);
         this._data = param1;
      }
      
      public function setBaseInfo(param1:GuildFightInfo, param2:GuildFightInfo) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         this.guild1 = int(param1.guild_id) * 100000 + int(param1.guild_server_id);
         this.guild2 = int(param2.guild_id) * 100000 + int(param2.guild_server_id);
         var _loc5_:Boolean = false;
         this.txt_guild1.text = param1.guildName;
         this.txt_server1.text = param1.serverName;
         this.txt_guild2.text = param2.guildName;
         this.txt_server2.text = param2.serverName;
         if(this.guild1 == this._data.guild1)
         {
            _loc3_ = int(this._data.leftnum_01);
            _loc4_ = int(this._data.leftnum_02);
            _loc5_ = this._data.winner == 1;
         }
         else
         {
            _loc3_ = int(this._data.leftnum_02);
            _loc4_ = int(this._data.leftnum_01);
            _loc5_ = this._data.winner == 2;
         }
         if(this._data.curState)
         {
            this.txt_leftNum1.text = StringUtil.substitute(Globalization.getString("guildService.13"),_loc3_);
            this.txt_leftNum2.text = StringUtil.substitute(Globalization.getString("guildService.13"),_loc4_);
         }
         else if(_loc5_)
         {
            this.txt_leftNum1.htmlText = Globalization.getString("guildService.30");
            this.txt_leftNum2.htmlText = Globalization.getString("guildService.31");
         }
         else
         {
            this.txt_leftNum1.htmlText = Globalization.getString("guildService.31");
            this.txt_leftNum2.htmlText = Globalization.getString("guildService.30");
         }
         this.btn_1.dispatchEvent(new MouseEvent(MouseEvent.CLICK));
      }
      
      public function updateInfo() : void
      {
         clearAllChild(this.box);
         var _loc1_:GuildChallengeProxy = GuildChallengeProxy(AppFacade.instance.retrieveProxy(GuildChallengeProxy.NAME));
         var _loc2_:Object = _loc1_.getRecordByID(this._data.replay_ids[this._index]);
         _loc2_ && this.box.addChild(new FightResultInfoPane(_loc2_[0] == this.guild1,_loc2_[1]));
      }
   }
}

