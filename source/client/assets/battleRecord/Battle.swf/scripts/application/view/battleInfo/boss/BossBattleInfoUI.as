package application.view.battleInfo.boss
{
   import application.model.BattleDataProxy;
   import application.view.battleInfo.HeroPropertyPanel.property.ArmyInfoWindow;
   import application.view.battleInfo.HeroPropertyPanel.property.HeroInfoWindow;
   import application.view.components.BattleButton;
   import battleConfig.BattleConfiger;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import flash.text.TextFormat;
   import flash.utils.getDefinitionByName;
   import game.manager.UIManager;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.employeesList.ImageSelectAbleButton;
   import game.mvc.AppFacade;
   import mmo.Core;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import model.PlayerListModel;
   import util.Globalization;
   
   public class BossBattleInfoUI extends UISprite
   {
      
      public var roleSkin:UISkin;
      
      public var roundLabel:Label;
      
      public var hpLabel:Label;
      
      public var rageLabel:Label;
      
      public var bossInfoLabel:Label;
      
      public var roleInfoLabel:Label;
      
      public var roleImage:ImageSelectAbleButton;
      
      public var bossImage:ImageSelectAbleButton;
      
      private var _bossImgURL:String;
      
      private var _heroImgURL:String;
      
      private var _seePlayerDetailInfo:BattleButton;
      
      private var _seeArmyDetailInfo:BattleButton;
      
      private var _info:PopUpWindow;
      
      private var _windowName:String;
      
      private var bossSkin:UISkin;
      
      private var roundBackSkin:UISkin;
      
      private var bossBloodSkin:UISkin;
      
      private var skinMask:MovieClip;
      
      private var rageAnimation:BossRageAnimationProgressBar;
      
      private var bloodAnimatio:BossBloodAnimationProgressBar;
      
      public function BossBattleInfoUI()
      {
         super();
      }
      
      public function reset() : void
      {
      }
      
      public function refresh() : void
      {
         if(this.bossSkin)
         {
            if(Core.stgW > this.bossSkin.width + 20)
            {
               this.bossSkin.x = Core.stgW - (this.bossSkin.width + 20);
            }
            else
            {
               this.bossSkin.x = Core.stgW;
            }
            this.bossSkin.y = 17;
         }
         if(this.roundBackSkin)
         {
            if(Core.stgW > this.roundBackSkin.width)
            {
               this.roundBackSkin.x = int((Core.stgW - this.roundBackSkin.width) * 0.44);
            }
            else
            {
               this.roundBackSkin.x = int(Core.stgW * 0.44);
            }
         }
         if(this.bossBloodSkin)
         {
            this.bossBloodSkin.x = this.bossSkin.x + 14;
            this.bossBloodSkin.y = this.bossSkin.y + 36;
         }
         if(this.bloodAnimatio)
         {
            this.bloodAnimatio.x = this.bossBloodSkin.x;
            this.bloodAnimatio.y = this.bossBloodSkin.y;
         }
         if(this.rageAnimation)
         {
            this.rageAnimation.x = this.bossSkin.x + 192;
            this.rageAnimation.y = this.bossSkin.y + 58;
         }
         if(this.skinMask)
         {
            this.skinMask.x = this.bossBloodSkin.x;
            this.skinMask.y = this.bossBloodSkin.y;
         }
         if(this.roundLabel)
         {
            this.roundLabel.x = this.roundBackSkin.x + this.roundBackSkin.width / 2 - 12;
            this.roundLabel.y = 20;
         }
         if(this.hpLabel)
         {
            this.hpLabel.x = this.bossBloodSkin.x;
            this.hpLabel.y = this.bossBloodSkin.y;
         }
         if(this.rageLabel)
         {
            this.rageLabel.x = this.rageAnimation.x + 160;
            this.rageLabel.y = this.rageAnimation.y - 5;
         }
         if(this.bossInfoLabel)
         {
            this.bossInfoLabel.x = this.bossSkin.x + 227;
            this.bossInfoLabel.y = this.bossSkin.y + 15;
         }
         if(this.roleInfoLabel)
         {
            this.roleInfoLabel.x = this.roleSkin.x + 114;
            this.roleInfoLabel.y = this.roleSkin.y + 26;
         }
         if(this._seePlayerDetailInfo)
         {
            this._seePlayerDetailInfo.x = this.roleSkin.x + this.roleSkin.width - 3 * this._seePlayerDetailInfo.width;
            this._seePlayerDetailInfo.y = this.roleSkin.y + this.roleSkin.height + 15 - this._seePlayerDetailInfo.height;
         }
         if(this._seeArmyDetailInfo)
         {
            this._seeArmyDetailInfo.x = this.bossSkin.x + this.bossSkin.width - 10 - 2 * this._seeArmyDetailInfo.width;
            this._seeArmyDetailInfo.y = this.bossSkin.y + this.bossSkin.height + 10 - this._seeArmyDetailInfo.height;
         }
         if(this.bossImage)
         {
            this.bossImage.x = this.bossSkin.x + 383;
            this.bossImage.y = this.bossSkin.y + 4;
         }
         if(this.roleImage)
         {
            this.roleImage.x = this.roleSkin.x + 15;
            this.roleImage.y = this.roleSkin.y;
         }
         var _loc1_:BattleDataProxy = AppFacade.instance.retrieveProxy(BattleDataProxy.NAME) as BattleDataProxy;
         this.bossInfoLabel.text = "lv  " + _loc1_.armyTeamModel.leaderLevel + _loc1_.armyTeamModel.teamName;
         this.roleInfoLabel.text = "lv  " + _loc1_.playerTeamModel.leaderLevel + _loc1_.playerTeamModel.teamName;
      }
      
      public function show() : void
      {
         this.roleSkin = UIManager.getUISkin("roleStateUIOfBossBattle");
         this.bossSkin = UIManager.getUISkin("bossStateUIOfBossBattle");
         this.roundBackSkin = UIManager.getUISkin("roundUIOfBossBattle");
         this.bossBloodSkin = UIManager.getUISkin("bloodSkinOfBossBattle");
         this.rageAnimation = new BossRageAnimationProgressBar();
         this.skinMask = new (getDefinitionByName("bloodMasker") as Class)() as MovieClip;
         if(this.roleSkin)
         {
            this.roleSkin.x = 5;
            this.roleSkin.y = 31;
            this.addChild(this.roleSkin);
         }
         if(this.bossSkin)
         {
            this.addChild(this.bossSkin);
         }
         if(this.roleImage == null)
         {
            this.roleImage = new ImageSelectAbleButton(10001);
            this.addChild(this.roleImage);
            this.roleImage.hideSkin();
         }
         if(this.bossImage == null)
         {
            this.bossImage = new ImageSelectAbleButton(10001);
            this.addChild(this.bossImage);
            this.bossImage.hideSkin();
         }
         if(this.roundBackSkin)
         {
            this.addChild(this.roundBackSkin);
         }
         this.bloodAnimatio = new BossBloodAnimationProgressBar();
         this.addChild(this.bloodAnimatio);
         if(this.bossBloodSkin)
         {
            this.bossBloodSkin.x = this.bossSkin.x + 14;
            this.bossBloodSkin.y = this.bossSkin.y + 36;
            this.addChild(this.bossBloodSkin);
         }
         this.bloodAnimatio.persentTo = 0;
         if(this.rageAnimation)
         {
            this.addChild(this.rageAnimation);
         }
         this.addChild(this.skinMask);
         this.bossBloodSkin.mask = this.skinMask;
         if(!this.roundLabel)
         {
            this.roundLabel = new Label("00",new TextFormat("宋体",20,16772806),[new GlowFilter(2565927,1,5,5,1000)]);
            this.roundLabel.y = 20;
         }
         if(!this.roundLabel.parent)
         {
            this.addChild(this.roundLabel);
         }
         this.roundLabel.text = "00";
         if(this.hpLabel == null)
         {
            this.hpLabel = new Label("",TextFormatLib.format_0xFFB932_13px_RIGHT,[FilterLib.glow_0x272727],false);
            this.hpLabel.width = 335;
            this.hpLabel.height = 40;
            this.addChild(this.hpLabel);
         }
         if(this.rageLabel == null)
         {
            this.rageLabel = new Label("",TextFormatLib.format_0xFFB932_13px,[FilterLib.glow_0x272727]);
            this.addChild(this.rageLabel);
         }
         if(this.bossInfoLabel == null)
         {
            this.bossInfoLabel = new Label("lv90 圣斗士",TextFormatLib.format_0xFFB932_13px,[FilterLib.glow_0x272727]);
            this.addChild(this.bossInfoLabel);
         }
         if(this.roleInfoLabel == null)
         {
            this.roleInfoLabel = new Label(" ",TextFormatLib.format_0xFFB932_13px,[FilterLib.glow_0x272727]);
            this.addChild(this.roleInfoLabel);
         }
         if(!this._seePlayerDetailInfo)
         {
            this._seePlayerDetailInfo = new BattleButton(Globalization.getString("Globalization.202"),68);
            this.addChild(this._seePlayerDetailInfo);
            this._seePlayerDetailInfo.addEventListener(MouseEvent.CLICK,this.handleSeePlayerTeamData);
         }
         if(!this._seeArmyDetailInfo)
         {
            this._seeArmyDetailInfo = new BattleButton(Globalization.getString("Globalization.202"),68);
            this.addChild(this._seeArmyDetailInfo);
            this._seeArmyDetailInfo.addEventListener(MouseEvent.CLICK,this.handleSeeArmyTeamData);
         }
         this.refresh();
      }
      
      override public function dispose() : void
      {
         super.dispose();
         this.removeHeroInfoWindow();
      }
      
      protected function handleSeeArmyTeamData(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         this.showHeroInfoWindow(2);
      }
      
      protected function handleSeePlayerTeamData(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         this.showHeroInfoWindow(1);
      }
      
      private function showHeroInfoWindow(param1:uint = 1) : void
      {
         this.removeHeroInfoWindow();
         if(param1 == 1)
         {
            if(PlayerListModel.instance.teamAIsHero)
            {
               this._info = new HeroInfoWindow(param1);
               this._windowName = HeroInfoWindow.NAME;
            }
            else
            {
               this._info = new ArmyInfoWindow(param1);
               this._windowName = ArmyInfoWindow.NAME;
            }
         }
         else if(PlayerListModel.instance.teamBIsHero)
         {
            this._info = new HeroInfoWindow(param1);
            this._windowName = HeroInfoWindow.NAME;
         }
         else
         {
            this._info = new ArmyInfoWindow(param1);
            this._windowName = ArmyInfoWindow.NAME;
         }
         PopUpCenter.addPopUp(this._windowName,this._info,true,true);
      }
      
      public function removeHeroInfoWindow() : void
      {
         if(Boolean(this._info) && Boolean(this._info.parent))
         {
            PopUpCenter.removePopUp(this._windowName);
         }
         this._info = null;
      }
      
      public function set bloodProcessToPercent(param1:Number) : void
      {
         if(param1 > 1 && param1 - 1 < 0.0001)
         {
            this.skinMask.x = this.bossBloodSkin.x + this.skinMask.width + 1;
            this.bloodAnimatio.persentTo = 1;
         }
         else
         {
            this.skinMask.x = this.bossBloodSkin.x + this.skinMask.width * (1 - param1);
            this.bloodAnimatio.persentTo = param1;
         }
      }
      
      public function set rageProcessTo(param1:int) : void
      {
         if(param1 > BattleConfiger.RAGE_MAX_VALUE)
         {
            this.rageAnimation.persentTo = 1;
         }
         else
         {
            this.rageAnimation.persentTo = param1 / BattleConfiger.RAGE_MAX_VALUE;
         }
      }
   }
}

