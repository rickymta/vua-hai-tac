package application.view.battleResult
{
   import application.view.battleInfo.HeroPropertyPanel.property.BattleHeroHeadImg;
   import flash.filters.GlowFilter;
   import flash.text.TextFormat;
   import game.data.group.HeroDataUtil;
   import game.manager.UIManager;
   import game.xmlParsers.upgrade.UpgradeManager;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import model.HeroBattleRewardData;
   import model.PlayerListModel;
   import model.PlayerModel;
   import sourceManager.SourceManager;
   import util.Globalization;
   
   public class BattleResultStrongWorldHeroImg extends UISprite
   {
      
      private var head:BattleHeroHeadImg;
      
      private var level:Label;
      
      private var levelUpInfo:Label;
      
      private var expUpinfo:Label;
      
      private var rageBar:BattleResultProgressBar;
      
      private var hpBar:BattleResultProgressBar;
      
      private var exp:BattleResultProgressBar;
      
      private var heroName:Label;
      
      private var _id:uint;
      
      private var _herodata:HeroBattleRewardData;
      
      public var useAnimation:Boolean = false;
      
      private var deathIcon:UISkin;
      
      public function BattleResultStrongWorldHeroImg()
      {
         super();
         this.graphics.beginFill(0,0);
         this.graphics.drawRect(0,0,160,50);
         this.graphics.endFill();
         this.addUI();
      }
      
      protected function addUI() : void
      {
         var _loc2_:UISkin = null;
         var _loc3_:UISkin = null;
         var _loc4_:Label = null;
         var _loc5_:UISkin = null;
         var _loc6_:UISkin = null;
         var _loc7_:Label = null;
         if(!this.head)
         {
            this.head = new BattleHeroHeadImg();
         }
         if(!this.head.parent)
         {
            this.deathIcon = UIManager.getUISkin("deathIcon");
            this.addChild(this.head);
            this.deathIcon.x = -10;
            this.deathIcon.y = -15;
            this.addChild(this.deathIcon);
         }
         if(!this.level)
         {
            this.level = new Label("lv100",new TextFormat("Verdana",11,16759090),[new GlowFilter(2565927,1,2,2,10)]);
            this.level.x = 53;
            this.level.y = 2;
         }
         if(!this.expUpinfo)
         {
            this.expUpinfo = new Label("+9999999",new TextFormat("Verdana",11,2031448),[new GlowFilter(2565927,1,2,2,10)]);
            this.expUpinfo.x = 90;
            this.expUpinfo.y = 2;
         }
         if(this.expUpinfo.parent)
         {
         }
         if(!this.heroName)
         {
            this.heroName = new Label(Globalization.getString("battle.43"),new TextFormat("宋体",12,16774606),[new GlowFilter(2565927,1,2,2,10)]);
            this.heroName.x = 53;
            this.heroName.y = 2;
         }
         if(!this.heroName.parent)
         {
            this.addChild(this.heroName);
         }
         if(this.level.parent)
         {
         }
         if(!this.levelUpInfo)
         {
            this.levelUpInfo = new Label("level up +5",new TextFormat("Verdana",11,16773194),[new GlowFilter(16740864,1,6,6,1.5)]);
            this.levelUpInfo.x = 89;
            this.levelUpInfo.y = -15;
         }
         if(this.levelUpInfo.parent)
         {
         }
         var _loc1_:TextFormat = new TextFormat();
         _loc1_.size = 10;
         _loc1_.color = 16777215;
         if(!this.hpBar)
         {
            _loc2_ = SourceManager.instance.getSkinByName(BattleSkinNames.TOOLTIP_RED_PROGRESS_BAR_PROGRESSSKIN);
            _loc3_ = SourceManager.instance.getSkinByName(BattleSkinNames.BATTLE_PROGRESS_BG_SKIN);
            this.hpBar = new BattleResultProgressBar(10000,9000,"",_loc2_,_loc3_,68,_loc1_);
            this.hpBar.x = 53;
            this.hpBar.y = 20;
         }
         if(!this.hpBar.parent)
         {
            _loc4_ = new Label(Globalization.getString("sail.52"),new TextFormat("宋体",12,16774606),[new GlowFilter(2565927,1,2,2,10)]);
            _loc4_.x = this.hpBar.x + 75;
            _loc4_.y = this.hpBar.y - 3;
            this.addChild(_loc4_);
            this.addChild(this.hpBar);
         }
         if(!this.rageBar)
         {
            _loc5_ = SourceManager.instance.getSkinByName(BattleSkinNames.TOOLTIP_ORANGE_PROGRESS_BAR_PROGRESSSKIN);
            _loc6_ = SourceManager.instance.getSkinByName(BattleSkinNames.BATTLE_PROGRESS_BG_SKIN);
            this.rageBar = new BattleResultProgressBar(10000,9000,"",_loc5_,_loc6_,68,_loc1_);
            this.rageBar.x = 53;
            this.rageBar.y = 36;
         }
         if(!this.rageBar.parent)
         {
            _loc7_ = new Label(Globalization.getString("battle.7"),new TextFormat("宋体",12,16774606),[new GlowFilter(2565927,1,2,2,10)]);
            _loc7_.x = this.rageBar.x + 75;
            _loc7_.y = this.rageBar.y - 3;
            this.addChild(_loc7_);
            this.addChild(this.rageBar);
         }
      }
      
      protected function removeUI() : void
      {
      }
      
      public function get data() : HeroBattleRewardData
      {
         return this._herodata;
      }
      
      public function set data(param1:HeroBattleRewardData) : void
      {
         var _loc2_:PlayerModel = null;
         this._herodata = param1;
         this.hpBar.mouseChildren = false;
         this.hpBar.mouseEnabled = false;
         this.hpBar.updateProgressByVal(this._herodata.heroHp,this._herodata.heroMaxHp,false);
         this.hpBar.valueInfo.text = (this._herodata.heroHp / this._herodata.heroMaxHp * 100).toFixed(1) + "%";
         this.hpBar.valueInfo.x += 10;
         this.rageBar.mouseChildren = false;
         this.rageBar.mouseEnabled = false;
         this.rageBar.updateProgressByVal(this._herodata.heroRage,100,false);
         this.rageBar.valueInfo.text = String(this._herodata.heroRage);
         this.rageBar.valueInfo.x += 10;
         if(!HeroDataUtil.isRoleHero(this._herodata.tid))
         {
            this.heroName.text = HeroDataUtil.indexHeroNameBytid(this._herodata.tid);
         }
         else
         {
            _loc2_ = PlayerListModel.instance.indexPlayer(this._herodata.uid);
            if(_loc2_ != null)
            {
               this.heroName.text = _loc2_.name;
            }
            else
            {
               this.heroName.text = this._herodata.team1Name;
            }
         }
         this.head.refresh(this._herodata.tid);
         if(this._herodata.heroHp <= 0)
         {
            this.deathIcon.visible = true;
         }
         else
         {
            this.deathIcon.visible = false;
         }
      }
      
      private function getUpLeftExp(param1:int, param2:int, param3:int, param4:uint) : int
      {
         var _loc5_:uint = 0;
         var _loc6_:int = 1;
         while(_loc6_ <= param2 - param1)
         {
            _loc5_ += UpgradeManager.instance.getNeedExpBylevel(HeroDataUtil.getHeroExpListid(param4),param1 + _loc6_ + 1);
            _loc6_++;
         }
         return uint(_loc5_ - param3);
      }
   }
}

