package application.view.battleResult
{
   import application.view.battleInfo.HeroPropertyPanel.property.BattleHeroHeadImg;
   import flash.display.MovieClip;
   import flash.filters.GlowFilter;
   import flash.text.TextFormat;
   import game.data.group.HeroDataUtil;
   import game.xmlParsers.upgrade.UpgradeManager;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import model.HeroBattleRewardData;
   import model.PlayerListModel;
   import model.PlayerModel;
   import sourceManager.SourceManager;
   import util.DisplayHelper;
   import util.Globalization;
   
   public class BattleResultHeroImg extends UISprite
   {
      
      private var head:BattleHeroHeadImg;
      
      private var level:Label;
      
      private var levelUpInfo:Label;
      
      private var expUpinfo:Label;
      
      private var exp:BattleResultProgressBar;
      
      private var heroName:Label;
      
      private var _id:uint;
      
      private var _herodata:HeroBattleRewardData;
      
      private var levelUpAnimation:MovieClip;
      
      public var useAnimation:Boolean = true;
      
      public function BattleResultHeroImg()
      {
         super();
         this.graphics.beginFill(0,0);
         this.graphics.drawRect(0,0,160,50);
         this.graphics.endFill();
         this.addUI();
      }
      
      protected function addUI() : void
      {
         var _loc1_:TextFormat = null;
         var _loc2_:UISkin = null;
         var _loc3_:UISkin = null;
         if(!this.head)
         {
            this.head = new BattleHeroHeadImg();
         }
         if(!this.head.parent)
         {
            this.addChild(this.head);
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
         if(!this.expUpinfo.parent)
         {
            this.addChild(this.expUpinfo);
         }
         if(!this.heroName)
         {
            this.heroName = new Label(Globalization.getString("battle.43"),new TextFormat("宋体",12,16774606),[new GlowFilter(2565927,1,2,2,10)]);
            this.heroName.x = 53;
            this.heroName.y = 17;
         }
         if(!this.heroName.parent)
         {
            this.addChild(this.heroName);
         }
         if(!this.level.parent)
         {
            this.addChild(this.level);
         }
         if(!this.levelUpInfo)
         {
            this.levelUpInfo = new Label("level up +5",new TextFormat("Verdana",11,16773194),[new GlowFilter(16740864,1,6,6,1.5)]);
            this.levelUpInfo.x = 89;
            this.levelUpInfo.y = -15;
         }
         if(!this.levelUpInfo.parent)
         {
            this.addChild(this.levelUpInfo);
         }
         if(!this.exp)
         {
            _loc1_ = new TextFormat();
            _loc1_.size = 10;
            _loc1_.color = 16777215;
            _loc2_ = SourceManager.instance.getSkinByName(BattleSkinNames.BATTLE_BLUE_PROGRESS_BAR_PROGRESSSKIN);
            _loc3_ = SourceManager.instance.getSkinByName(BattleSkinNames.BATTLE_PROGRESS_BG_SKIN);
            this.exp = new BattleResultProgressBar(10000,9000,"",_loc2_,_loc3_,68,_loc1_);
            this.exp.x = 53;
            this.exp.y = 36;
         }
         if(!this.exp.parent)
         {
            this.addChild(this.exp);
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
         var expid:int;
         var needExp:int;
         var now:int;
         var expList:Array = null;
         var i:int = 0;
         var data:PlayerModel = null;
         var value:HeroBattleRewardData = param1;
         this._herodata = value;
         this.level.text = "Lv " + this._herodata.upLevel.toString();
         if(this._herodata.upLevel - this._herodata.level > 0)
         {
            this.levelUpInfo.text = "level up +" + (this._herodata.upLevel - this._herodata.level);
            DisplayHelper.removeFromStage(this.levelUpAnimation);
            this.levelUpAnimation = SourceManager.instance.getMovieClipAnimation("levelUpAnimationOfBattle");
            this.addChild(this.levelUpAnimation);
            this.levelUpAnimation.addFrameScript(this.levelUpAnimation.totalFrames - 1,function():void
            {
               levelUpAnimation.addFrameScript(levelUpAnimation.totalFrames - 1,function():void
               {
                  levelUpAnimation.addFrameScript(levelUpAnimation.totalFrames - 1,null);
                  levelUpAnimation.stop();
                  DisplayHelper.removeFromStage(levelUpAnimation);
               });
            });
            this.levelUpAnimation.gotoAndPlay(2);
         }
         else
         {
            this.levelUpInfo.text = "";
         }
         expid = int(HeroDataUtil.getHeroExpListid(this._herodata.tid));
         expid = expid > 1 ? expid : 1;
         needExp = int(UpgradeManager.instance.getNeedExpBylevel(expid,this._herodata.upLevel + 1));
         now = this._herodata.exp;
         this.exp.mouseChildren = true;
         this.exp.mouseEnabled = true;
         this.exp.setToolTip(now + "/" + needExp);
         if(this._herodata.upLevel - this._herodata.level > 1 && this.useAnimation)
         {
            expList = [];
            i = 0;
            while(i < this._herodata.upLevel - this._herodata.level)
            {
               expList[i] = 100 * i + 100;
               i++;
            }
            expList[expList.length - 1] = UpgradeManager.instance.getNeedExpBylevel(expid,this._herodata.upLevel + 1);
            this.exp.playMulityTime(this._herodata.upLevel - this._herodata.level,0.6,expList,0,now);
         }
         else
         {
            this.exp.updateProgressByVal(0,needExp,false);
            this.exp.updateProgressByVal(now,needExp,this.useAnimation);
         }
         this.exp.valueInfo.text = (now / needExp * 100).toFixed(1) + "%";
         this.expUpinfo.text = "+" + this._herodata.upExp;
         if(!HeroDataUtil.isRoleHero(this._herodata.tid))
         {
            this.heroName.text = HeroDataUtil.indexHeroNameBytid(this._herodata.tid);
         }
         else
         {
            data = PlayerListModel.instance.indexPlayer(this._herodata.uid);
            if(data != null)
            {
               this.heroName.text = data.name;
            }
            else
            {
               this.heroName.text = this._herodata.team1Name;
            }
         }
         this.head.refresh(this._herodata.tid);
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

