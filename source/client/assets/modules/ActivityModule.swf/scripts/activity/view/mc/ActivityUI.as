package activity.view.mc
{
   import activity.manager.ActivityConfigs;
   import activity.view.activityItem.BaseActicityItem;
   import activity.view.activityItem.BattleFieldActivityItem;
   import activity.view.activityItem.BlackShopActItem;
   import activity.view.activityItem.BoatActivityItem;
   import activity.view.activityItem.BossActivityItem;
   import activity.view.activityItem.CardActivityItem;
   import activity.view.activityItem.GuildActivityItem;
   import activity.view.activityItem.GuildDefendItem;
   import activity.view.activityItem.KingActivityItem;
   import activity.view.activityItem.PeakFightActivityItem;
   import activity.view.activityItem.PirateArenaItem;
   import activity.view.activityItem.StrongWorldFightActivityItem;
   import activity.view.activityItem.TeamActivityItem;
   import activity.view.activityItem.WorldTreeActivityItem;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.text.TextFormat;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.xmlParsers.activity.Activity;
   import game.xmlParsers.activity.ActivityManager;
   import game.xmlParsers.activity.ActivityType;
   import game.xmlParsers.activity.categoryActivity.GuildChallengeActi;
   import game.xmlParsers.activity.categoryActivity.PeakFightActi;
   import game.xmlParsers.activity.categoryActivity.ServerChallengeActi;
   import game.xmlParsers.activity.categoryActivity.TeamChallengeActi;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.PageNavigator;
   import mmo.ui.control.scrollPane.ScrollPane;
   import util.Globalization;
   
   public class ActivityUI extends Sprite
   {
      
      private var _leftListContainer:Sprite;
      
      public var pageBtn:PageNavigator;
      
      public var activityList:Vector.<BaseActicityItem>;
      
      private var _allactivityList:Vector.<BaseActicityItem>;
      
      public var iconList:Array = [];
      
      private var _rightInfoContainer:Sprite;
      
      private var _activityImg:Icon;
      
      private var _openTimeLabel:Label;
      
      private var _openTimeValue:Label;
      
      private var _descScrollPane:ScrollPane;
      
      private var _infoTF:Label;
      
      public var clickIconHandler:Function;
      
      public function ActivityUI()
      {
         super();
         this._allactivityList = new Vector.<BaseActicityItem>();
         this.activityList = new Vector.<BaseActicityItem>();
         this._leftListContainer = new Sprite();
         this.addChild(this._leftListContainer);
         var _loc1_:UISkin = UIManager.getUISkin("pane_bg");
         _loc1_.setSize(135,ActivityConfigs.ACTIVITY_BG_HEIGHT);
         this._leftListContainer.addChild(_loc1_);
         var _loc2_:Label = new Label(Globalization.getString("activity.7"),TextFormatLib.format_0xebce82_12px);
         _loc2_.x = 40;
         _loc2_.y = 2;
         this._leftListContainer.addChild(_loc2_);
         this.pageBtn = new PageNavigator();
         this.pageBtn.x = 20;
         this.pageBtn.y = 365;
         this._leftListContainer.addChild(this.pageBtn);
         this._rightInfoContainer = new Sprite();
         this._rightInfoContainer.x = 140;
         this.addChild(this._rightInfoContainer);
         var _loc3_:UISkin = UIManager.getUISkin("group_bg");
         _loc3_.width = 512;
         _loc3_.height = ActivityConfigs.ACTIVITY_BG_HEIGHT;
         this._rightInfoContainer.addChild(_loc3_);
         var _loc4_:UISkin = UIManager.getUISkin("formation_bg");
         _loc4_.setSize(487,256);
         _loc4_.x = 10;
         _loc4_.y = 7;
         this._rightInfoContainer.addChild(_loc4_);
         this._activityImg = new Icon();
         this._activityImg.x = 11;
         this._activityImg.y = 8;
         this._rightInfoContainer.addChild(this._activityImg);
         this._openTimeLabel = new Label(Globalization.getString("activity.8"),TextFormatLib.format_0x00a8ff_12px);
         this._openTimeLabel.x = 18;
         this._openTimeLabel.y = 220;
         this._rightInfoContainer.addChild(this._openTimeLabel);
         var _loc5_:TextFormat = TextFormatLib.format_0xFFED89_12px;
         _loc5_.leading = 1.4;
         this._openTimeValue = new Label("",_loc5_);
         this._openTimeValue.x = 18;
         this._openTimeValue.y = 240;
         this._rightInfoContainer.addChild(this._openTimeValue);
         var _loc6_:UISkin = UIManager.getUISkin("text_bg");
         _loc6_.y = 267;
         _loc6_.setSize(500,125);
         this._rightInfoContainer.addChild(_loc6_);
         var _loc7_:Label = new Label(Globalization.getString("activity.9"),TextFormatLib.format_0xFFB932_12px);
         _loc7_.x = 10;
         _loc7_.y = 268;
         this._rightInfoContainer.addChild(_loc7_);
         this._descScrollPane = new ScrollPane(502,102);
         this._descScrollPane.y = 285;
         this._rightInfoContainer.addChild(this._descScrollPane);
         var _loc8_:Sprite = new Sprite();
         _loc8_.y = 4;
         this._descScrollPane.addToPane(_loc8_);
         this._infoTF = new Label(Globalization.huodongjieshao,TextFormatLib.format_0xFFED89_12px);
         this._infoTF.x = 10;
         this._infoTF.wordWrap = true;
         this._infoTF.width = 485;
         _loc8_.addChild(this._infoTF);
         this._infoTF.mouseWheelEnabled = false;
         this.initUI();
      }
      
      private function initUI() : void
      {
         var _loc5_:Activity = null;
         var _loc6_:ActivityIcon = null;
         var _loc7_:BaseActicityItem = null;
         var _loc1_:int = 10;
         var _loc2_:int = 40;
         var _loc3_:int = 0;
         while(_loc3_ < ActivityConfigs.ACTIVITY_LIST_MAX)
         {
            _loc6_ = new ActivityIcon();
            _loc6_.setSize(50,50);
            _loc6_.x = _loc1_ + _loc3_ % 2 * 60;
            _loc6_.y = _loc2_ + int(_loc3_ / 2) * 60;
            _loc6_.addEventListener(MouseEvent.CLICK,this.onIconMouseClick);
            _loc6_.buttonMode = true;
            _loc6_.visible = false;
            _loc6_.enableMouseOver(true);
            _loc6_.activeEffect = false;
            this._leftListContainer.addChild(_loc6_);
            this.iconList.push(_loc6_);
            _loc3_ += 1;
         }
         var _loc4_:Vector.<Activity> = ActivityManager.getAllActivities();
         for each(_loc5_ in _loc4_)
         {
            if(_loc5_.type == ActivityType.DAILY && int(_loc5_.action) == ActivityTypeAction.WORLDBOSS)
            {
               _loc7_ = new BossActivityItem(_loc5_);
            }
            else if(_loc5_.type == ActivityType.BATTLE_GROUND)
            {
               _loc7_ = new BattleFieldActivityItem(_loc5_);
            }
            else if(_loc5_.type == ActivityType.CARD_PLAYGROUND)
            {
               _loc7_ = new CardActivityItem(_loc5_);
            }
            else if(_loc5_.type == ActivityType.STRIDE_GUILD_BATTLE)
            {
               _loc7_ = new GuildActivityItem(_loc5_);
            }
            else if(_loc5_.type == ActivityType.STRIDE_BATTLE)
            {
               _loc7_ = new KingActivityItem(_loc5_);
            }
            else if(_loc5_.type == ActivityType.STRIDE_TEAM_BATTLE)
            {
               _loc7_ = new TeamActivityItem(_loc5_);
            }
            else if(_loc5_.type == ActivityType.WORLD_TREE)
            {
               _loc7_ = new WorldTreeActivityItem(_loc5_);
            }
            else if(_loc5_.type == ActivityType.STRIDE_BOAT_BATTLE)
            {
               _loc7_ = new BoatActivityItem(_loc5_);
            }
            else if(_loc5_.type == ActivityType.PIRATE_ARENA_BATTLE)
            {
               _loc7_ = new PirateArenaItem(_loc5_);
            }
            else if(_loc5_.type == ActivityType.GUILD_DEFEND)
            {
               _loc7_ = new GuildDefendItem(_loc5_);
            }
            else if(_loc5_.type == ActivityType.STRONG_WORLD_FIGHT)
            {
               _loc7_ = new StrongWorldFightActivityItem(_loc5_);
            }
            else if(_loc5_.type == ActivityType.BLACK_SHOP)
            {
               _loc7_ = new BlackShopActItem(_loc5_);
            }
            else if(_loc5_.type == ActivityType.PEAK_FIGHT)
            {
               _loc7_ = new PeakFightActivityItem(_loc5_);
            }
            else
            {
               _loc7_ = new BaseActicityItem(_loc5_);
            }
            this._allactivityList.push(_loc7_);
         }
      }
      
      private function onIconMouseClick(param1:MouseEvent) : void
      {
         this.clickIconHandler && this.clickIconHandler(param1.target as ActivityIcon);
      }
      
      private function updateTimeLablePos(param1:int) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         var _loc5_:Array = null;
         var _loc6_:int = 0;
         var _loc7_:Array = null;
         var _loc8_:Array = null;
         this._infoTF.defaultTextFormat = TextFormatLib.format_0xFFED89_12px;
         if(param1 == ActivityType.BATTLE_GROUND)
         {
            this._openTimeValue.y = 260 - this._openTimeValue.height;
            this._openTimeLabel.y = this._openTimeValue.y - this._openTimeLabel.height;
         }
         else if(param1 == ActivityType.STRIDE_BATTLE)
         {
            _loc2_ = int(MainData.getInstance().serviceChallengeData.id);
            _loc3_ = ServerChallengeActi.getCurBattleTimeInfo(_loc2_);
            this._openTimeLabel.text = _loc3_[0];
            this._openTimeValue.htmlText = _loc3_[1];
            this._infoTF.htmlText = decodeURIComponent(_loc3_[2].replace(/\\n/g,"\n"));
            this._descScrollPane.nowUpdateUI();
         }
         else if(param1 == ActivityType.STRIDE_GUILD_BATTLE)
         {
            _loc4_ = int(MainData.getInstance().guildChallengeData.id);
            _loc5_ = GuildChallengeActi.getCurGuildBattleTimeInfo(_loc4_);
            this._openTimeLabel.text = _loc5_[0];
            this._openTimeValue.htmlText = _loc5_[1];
            this._infoTF.htmlText = decodeURIComponent(_loc5_[2].replace(/\\n/g,"\n"));
            this._descScrollPane.nowUpdateUI();
         }
         else if(param1 == ActivityType.STRIDE_TEAM_BATTLE)
         {
            _loc6_ = int(MainData.getInstance().teamChallengeData.id);
            _loc7_ = TeamChallengeActi.getCurTeamBattleTimeInfo(_loc6_);
            this._openTimeLabel.text = _loc7_[0];
            this._openTimeValue.htmlText = _loc7_[1];
            this._infoTF.htmlText = decodeURIComponent(_loc7_[2].replace(/\\n/g,"\n"));
            this._descScrollPane.nowUpdateUI();
         }
         else if(param1 == ActivityType.PEAK_FIGHT)
         {
            _loc8_ = PeakFightActi.getInfo();
            if(!_loc8_.length)
            {
               return;
            }
            if(_loc8_[0])
            {
               this._openTimeLabel.text = _loc8_[0] + "";
            }
            if(_loc8_[1])
            {
               this._openTimeValue.htmlText = _loc8_[1] + "";
            }
            if(_loc8_[2] != null)
            {
               this._infoTF.htmlText = decodeURIComponent(_loc8_[2].replace(/\\n/g,"\n"));
            }
            this._descScrollPane.nowUpdateUI();
         }
      }
      
      public function clearActivityItem() : void
      {
         var _loc1_:BaseActicityItem = null;
         for each(_loc1_ in this._allactivityList)
         {
            if(!_loc1_)
            {
               return;
            }
            _loc1_.removeBtns();
         }
      }
      
      public function initActicityList(param1:int) : void
      {
         var _loc2_:BaseActicityItem = null;
         var _loc5_:BaseActicityItem = null;
         var _loc6_:Boolean = false;
         for each(_loc2_ in this._allactivityList)
         {
            _loc6_ = Boolean(_loc2_.activityData.isShow());
            if(_loc6_)
            {
               if(this.activityList.indexOf(_loc2_) == -1)
               {
                  this.activityList.push(_loc2_);
                  _loc2_.removeBtns();
               }
            }
         }
         if(param1 > 0)
         {
            this.getPage(param1);
            this.pageBtn.totalPage = Math.ceil(this.activityList.length / 10);
            return;
         }
         var _loc3_:int = 1;
         var _loc4_:Array = ActivityManager.NEED_EFFECT_ACTI;
         for each(_loc5_ in this.activityList)
         {
            if(Boolean(_loc5_.activityData.isActive()) && _loc4_.indexOf(_loc5_.activityData.type) != -1)
            {
               _loc3_ = this.activityList.indexOf(_loc5_);
               _loc3_ += 1;
               break;
            }
         }
         this.pageBtn.currentPage = Math.ceil(_loc3_ / 10);
         this.pageBtn.totalPage = Math.ceil(this.activityList.length / 10);
      }
      
      public function setActicityInfo(param1:BaseActicityItem) : void
      {
         if(!param1)
         {
            return;
         }
         this._activityImg.setData(UrlManager.getActivityBGUrl(param1.activityData.bg));
         this._openTimeLabel.y = 220;
         this._openTimeLabel.text = param1.activityData.titleInfo;
         this._openTimeValue.y = 240;
         this._openTimeValue.htmlText = decodeURIComponent(param1.activityData.timeInfo.replace(/\\n/g,"\n"));
         this._infoTF.htmlText = decodeURIComponent(param1.activityData.description.replace(/\\n/g,"\n"));
         this._descScrollPane.nowUpdateUI();
         this.updateTimeLablePos(param1.activityData.type);
      }
      
      public function setActivityData() : void
      {
         var _loc4_:ActivityIcon = null;
         var _loc5_:BaseActicityItem = null;
         var _loc1_:int = int(this.pageBtn.currentPage);
         var _loc2_:int = (_loc1_ - 1) * ActivityConfigs.ACTIVITY_LIST_MAX;
         var _loc3_:int = _loc1_ * ActivityConfigs.ACTIVITY_LIST_MAX;
         var _loc6_:int = _loc2_;
         while(_loc6_ < _loc3_)
         {
            _loc4_ = this.iconList[_loc6_ % ActivityConfigs.ACTIVITY_LIST_MAX];
            _loc4_.visible = false;
            _loc4_.selected = false;
            _loc4_.activeEffect = false;
            if(_loc6_ < this.activityList.length)
            {
               _loc5_ = this.activityList[_loc6_] as BaseActicityItem;
               _loc4_.activityItem = _loc5_;
               _loc4_.id = _loc5_.activityData.id;
               _loc4_.type = _loc5_.activityData.type;
               _loc4_.setToolTip(decodeURIComponent(_loc5_.activityData.name.replace(/\\n/g,"\n")));
               _loc4_.setData(UrlManager.getActivityIconUrl(_loc5_.activityData.icon));
               _loc4_.visible = true;
            }
            _loc6_++;
         }
      }
      
      public function getIconById(param1:int) : ActivityIcon
      {
         var _loc2_:ActivityIcon = null;
         for each(_loc2_ in this.iconList)
         {
            if(_loc2_.id == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function getPage(param1:int) : Boolean
      {
         var _loc3_:BaseActicityItem = null;
         var _loc4_:int = 0;
         var _loc2_:int = 1;
         for each(_loc3_ in this._allactivityList)
         {
            if(_loc3_.activityData.id == param1)
            {
               _loc2_ = this.activityList.indexOf(_loc3_);
               _loc2_++;
               break;
            }
         }
         _loc4_ = Math.ceil(_loc2_ / ActivityConfigs.ACTIVITY_LIST_MAX);
         _loc4_ = _loc4_ > 1 ? _loc4_ : 1;
         if(this.pageBtn.currentPage == _loc4_)
         {
            return true;
         }
         this.pageBtn.currentPage = _loc4_;
         return false;
      }
      
      public function getActivityItemById(param1:int) : BaseActicityItem
      {
         var _loc2_:BaseActicityItem = null;
         for each(_loc2_ in this._allactivityList)
         {
            if(_loc2_.activityData.id == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function addBtns(param1:BaseActicityItem) : void
      {
         param1.x = 490 - param1.diffX;
         param1.y = 395;
         this._rightInfoContainer.addChild(param1);
      }
   }
}

