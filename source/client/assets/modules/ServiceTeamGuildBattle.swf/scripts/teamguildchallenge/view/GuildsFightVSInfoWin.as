package teamguildchallenge.view
{
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   import flash.text.TextFieldAutoSize;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.ClassFactory;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.list.List;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.tab.TabButton;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import teamguildchallenge.proxy.GuildFightInfo;
   import teamguildchallenge.proxy.TeamGuildChallengeProxy;
   import teamguildchallenge.view.ui.FightResultInfoPane;
   import teamguildchallenge.view.ui.VSInfoPane;
   import util.Globalization;
   
   public class GuildsFightVSInfoWin extends PopUpWindow
   {
      
      public static const NAME:String = "teamguildchallenge.view.GuildsFightVSInfoWin";
      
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
      
      private var txt_team1:Label;
      
      private var txt_leftNum1:Label;
      
      private var txt_server2:Label;
      
      private var txt_team2:Label;
      
      private var txt_leftNum2:Label;
      
      private var guild1:int;
      
      private var guild2:int;
      
      private var team1NameLabel:Label;
      
      private var team1NameLabe2:Label;
      
      private var scoreNameLabel:Label;
      
      private var list:List;
      
      private var listSc:ScrollPane;
      
      public function GuildsFightVSInfoWin(param1:UISkin = null, param2:Boolean = true)
      {
         var _loc3_:DisplayObject = null;
         super(440,465,param1,param2);
         isLive = false;
         this.setTitleImageData(AssetManager.getImgData("TeamChallengeIcon117"),-18);
         addChild(_loc3_ = UIManager.getUISkin("text_bg_2"));
         _loc3_.x = 10;
         _loc3_.y = 40;
         (_loc3_ as UISkin).setSize(420,36);
         addChild(this.scoreNameLabel = new Label("",TextFormatLib.format_0x0003E9_14px));
         this.scoreNameLabel.x = 220;
         this.scoreNameLabel.y = 55;
         this.scoreNameLabel.autoSize = TextFieldAutoSize.CENTER;
         addChild(_loc3_ = UIManager.getUISkin("pane_bg_light"));
         _loc3_.x = 5;
         _loc3_.y = 75;
         (_loc3_ as UISkin).setSize(430,350);
         addChild(_loc3_ = UIManager.getUISkin("group_bg"));
         _loc3_.x = 10;
         _loc3_.y = 80;
         (_loc3_ as UISkin).setSize(420,340);
         addChild(this.listSc = new ScrollPane(390,320));
         addChild(this.list = new List(370,120,new ClassFactory(GuildsFightVSInfoWinItem),5));
         this.list.canFouces = this.list.canSelected = false;
         this.listSc.x = 35;
         this.listSc.y = 90;
         this.listSc.addToPane(this.list);
      }
      
      public function setData(param1:Object) : void
      {
         var _loc4_:String = null;
         var _loc5_:String = null;
         var _loc8_:int = 0;
         var _loc9_:Array = null;
         var _loc10_:* = undefined;
         var _loc11_:int = 0;
         var _loc12_:* = undefined;
         var _loc2_:Array = [1,2,3,4,5];
         var _loc3_:Array = [];
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         for each(_loc8_ in _loc2_)
         {
            if(!param1[_loc8_])
            {
               _loc3_.push({
                  "index":_loc8_,
                  "records":null
               });
            }
            else
            {
               _loc9_ = [];
               for each(_loc10_ in param1[_loc8_])
               {
                  _loc9_.push(_loc10_);
               }
               _loc3_.push({
                  "index":_loc8_,
                  "records":_loc9_
               });
               _loc11_ = 0;
               for each(_loc12_ in _loc9_)
               {
                  _loc4_ = _loc12_.team1Name;
                  _loc5_ = _loc12_.team2Name;
                  if(_loc12_.success)
                  {
                     _loc11_++;
                  }
               }
               if(_loc11_ > 1)
               {
                  _loc6_++;
               }
               else
               {
                  _loc7_++;
               }
            }
         }
         if(_loc4_ != null && _loc5_ != null)
         {
            this.scoreNameLabel.htmlText = StringUtil.substitute(Globalization.getString("TeamChallengeModule.8"),_loc4_,_loc5_,_loc6_,_loc7_);
         }
         else
         {
            this.scoreNameLabel.visible = false;
         }
         this.list.clearAll();
         this.list.addItems(_loc3_);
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
         var _loc4_:TeamGuildChallengeProxy = TeamGuildChallengeProxy(AppFacade.instance.retrieveProxy(TeamGuildChallengeProxy.NAME));
         if(this._data.replay_ids[this._index])
         {
            this.txt_desc.text = Globalization.getString("guildService.8");
            _loc5_ = _loc4_.getRecordByID(this._data.replay_ids[this._index]);
            if(!_loc5_)
            {
               AppFacade.instance.sendNotification(NoticeConst.CS_TEAM_GUILDSERVICEWAR_GETRECORD,{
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
         var _loc5_:Boolean = false;
         this.txt_team1.text = param1.teamName;
         this.txt_server1.text = param1.serverName;
         this.txt_team2.text = param2.teamName;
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
         var _loc1_:TeamGuildChallengeProxy = TeamGuildChallengeProxy(AppFacade.instance.retrieveProxy(TeamGuildChallengeProxy.NAME));
         var _loc2_:Object = _loc1_.getRecordByID(this._data.replay_ids[this._index]);
         _loc2_ && this.box.addChild(new FightResultInfoPane(_loc2_[0] == this.guild1,_loc2_[1]));
      }
   }
}

