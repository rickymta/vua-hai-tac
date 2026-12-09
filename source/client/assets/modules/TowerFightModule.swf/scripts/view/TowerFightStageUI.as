package view
{
   import com.greensock.TweenLite;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import mediator.BigLevelMediator;
   import mmo.Core;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class TowerFightStageUI extends UISprite
   {
      
      public var btnLeave:Button;
      
      public var formation:Button;
      
      public var partner:Button;
      
      public var helpBtn:Button;
      
      public var tavernBtn:Button;
      
      public var bigLevel:TowerStep;
      
      public var hideLevelMc:MovieClip;
      
      public var hideBtn1:Button;
      
      public var hideBtn2:Button;
      
      public var hideBtn3:Button;
      
      public var hideBtn4:Button;
      
      public var hideBtn5:Button;
      
      public var getAward:Button;
      
      public var getAwardTip:SmallLevelTip;
      
      public var shengyucishu:Label;
      
      public var shengyucishuGold:Label;
      
      public var costGlod:Label;
      
      public var showHandle:Function;
      
      public var passLevel1Effect:MovieClip;
      
      public var passLevel2Effect:MovieClip;
      
      public var passLevel3Effect:MovieClip;
      
      public var passLevel4Effect:MovieClip;
      
      public var passLevel5Effect:MovieClip;
      
      public var changeWin:TowerList;
      
      public var towerDese:TowerDecsWin;
      
      public var getAward_Bg:UISkin;
      
      public var yuansuBg:UISkin;
      
      public var nengliangBg:UISkin;
      
      public var emoyinziBg:UISkin;
      
      public var yuansuIcon:UISkin;
      
      public var nengliangIcon:UISkin;
      
      public var emoyinziIcon:UISkin;
      
      public var yuansuTxt:Label;
      
      public var nengliangTxt:Label;
      
      public var emoyinziTxt:Label;
      
      public var yuansu:Label;
      
      public var nengliang:Label;
      
      public var emoyinzi:Label;
      
      public var leftBtn:ImgButton;
      
      public var rightBtn:ImgButton;
      
      public var oneTower:MovieClip;
      
      public var twoTower:MovieClip;
      
      public var threeTower:MovieClip;
      
      public var fourTower:MovieClip;
      
      public function TowerFightStageUI()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("booster_bg");
         _loc1_.x = 50;
         _loc1_.y = 20;
         addChild(_loc1_);
         this.btnLeave = new Button("",null,120,UIManager.getMultiUISkin("btn_back"));
         this.btnLeave.x = Core.stgW - 15 - this.btnLeave.width;
         this.btnLeave.y = 7;
         addChild(this.btnLeave);
         this.formation = new Button("",null,120,UIManager.getMultiUISkin("formation2"));
         this.formation.x = this.btnLeave.x - 15 - this.formation.width;
         this.formation.y = this.btnLeave.y;
         addChild(this.formation);
         this.partner = new Button("",null,120,UIManager.getMultiUISkin("partner"));
         this.partner.x = this.formation.x - 15 - this.partner.width;
         this.partner.y = this.formation.y;
         addChild(this.partner);
         this.helpBtn = new Button("",null,120,UIManager.getMultiUISkin("soul_Help_button"));
         this.helpBtn.x = this.partner.x - 15 - this.helpBtn.width;
         this.helpBtn.y = this.partner.y;
         addChild(this.helpBtn);
         this.tavernBtn = new Button("",null,120,UIManager.getMultiUISkin("Tavern"));
         this.tavernBtn.x = this.helpBtn.x - 15 - this.helpBtn.width;
         this.tavernBtn.y = this.helpBtn.y;
         this.tavernBtn.setToolTip(Globalization.getString("towerfight.38"));
         addChild(this.tavernBtn);
         this.changeWin = new TowerList();
         addChild(this.changeWin);
         this.bigLevel = new TowerStep();
         addChild(this.bigLevel);
         this.towerDese = new TowerDecsWin();
         addChild(this.towerDese);
         this.leftBtn = new ImgButton(UIManager.getMultiUISkin("btn_packUp"));
         this.leftBtn.visible = false;
         addChild(this.leftBtn);
         this.leftBtn.addEventListener(MouseEvent.CLICK,this.onClickFlexBtn);
         this.rightBtn = new ImgButton(UIManager.getMultiUISkin("btn_openUp"));
         addChild(this.rightBtn);
         this.rightBtn.addEventListener(MouseEvent.CLICK,this.onClickFlexBtn);
         this.hideBtn1 = new Button(Globalization.getString("towerfight.39"),null,60,UIManager.getMultiUISkin("recharge_btn"));
         this.hideBtn1.visible = false;
         this.hideBtn1.setToolTip(Globalization.getString("towerfight.51"));
         addChild(this.hideBtn1);
         this.hideBtn2 = new Button(Globalization.getString("towerfight.39"),null,60,UIManager.getMultiUISkin("recharge_btn"));
         this.hideBtn2.visible = false;
         this.hideBtn2.setToolTip(Globalization.getString("towerfight.51"));
         addChild(this.hideBtn2);
         this.hideBtn3 = new Button(Globalization.getString("towerfight.39"),null,60,UIManager.getMultiUISkin("recharge_btn"));
         this.hideBtn3.visible = false;
         this.hideBtn3.setToolTip(Globalization.getString("towerfight.51"));
         addChild(this.hideBtn3);
         this.hideBtn4 = new Button(Globalization.getString("towerfight.39"),null,60,UIManager.getMultiUISkin("recharge_btn"));
         this.hideBtn4.visible = false;
         this.hideBtn4.setToolTip(Globalization.getString("towerfight.51"));
         addChild(this.hideBtn4);
         this.hideBtn5 = new Button(Globalization.getString("towerfight.39"),null,60,UIManager.getMultiUISkin("recharge_btn"));
         this.hideBtn5.visible = false;
         this.hideBtn5.setToolTip(Globalization.getString("towerfight.51"));
         addChild(this.hideBtn5);
         this.oneTower = AssetManager.getMc("oneTower");
         this.oneTower.gotoAndStop(1);
         this.oneTower.visible = false;
         addChild(this.oneTower);
         this.twoTower = AssetManager.getMc("towTower");
         this.twoTower.gotoAndStop(1);
         this.twoTower.visible = false;
         addChild(this.twoTower);
         this.threeTower = AssetManager.getMc("threeTower");
         this.threeTower.gotoAndStop(1);
         this.threeTower.visible = false;
         addChild(this.threeTower);
         this.fourTower = AssetManager.getMc("fourTower");
         this.fourTower.gotoAndStop(1);
         this.fourTower.visible = false;
         addChild(this.fourTower);
         this.hideLevelMc = AssetManager.getMc("hideBtnMc");
         this.hideLevelMc.width = 65;
         this.hideLevelMc.height = 38;
         this.hideLevelMc.visible = false;
         addChild(this.hideLevelMc);
         this.getAward = new Button("",null,80,UIManager.getMultiUISkin("getAward"));
         addChildAt(this.getAward,0);
         this.getAward_Bg = UIManager.getUISkin("text_bg_17");
         this.getAward_Bg.setSize(477,82);
         addChildAt(this.getAward_Bg,0);
         this.shengyucishu = new Label("",TextFormatLib.format_0xffb932_12px);
         addChild(this.shengyucishu);
         this.shengyucishuGold = new Label("",TextFormatLib.format_0xFFB932_12px);
         addChild(this.shengyucishuGold);
         this.costGlod = new Label("",TextFormatLib.format_0xffb932_12px);
         addChild(this.costGlod);
         this.yuansuBg = UIManager.getUISkin("level_bg");
         this.yuansuBg.width = 150;
         addChild(this.yuansuBg);
         this.nengliangBg = UIManager.getUISkin("level_bg");
         this.nengliangBg.width = 150;
         addChild(this.nengliangBg);
         this.emoyinziBg = UIManager.getUISkin("level_bg");
         this.emoyinziBg.width = 150;
         addChild(this.emoyinziBg);
         this.yuansuTxt = new Label(Globalization.getString("split.24"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         addChild(this.yuansuTxt);
         this.nengliangTxt = new Label(Globalization.getString("split.25"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         addChild(this.nengliangTxt);
         this.emoyinziTxt = new Label(Globalization.getString("finestrength.7"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         addChild(this.emoyinziTxt);
         this.yuansu = new Label("",TextFormatLib.format_0xFFFFFF_11px,[FilterLib.glow_0x272727]);
         addChild(this.yuansu);
         this.nengliang = new Label("",TextFormatLib.format_0xFFFFFF_11px,[FilterLib.glow_0x272727]);
         addChild(this.nengliang);
         this.emoyinzi = new Label("",TextFormatLib.format_0xFFFFFF_11px,[FilterLib.glow_0x272727]);
         addChild(this.emoyinzi);
         this.yuansuIcon = UIManager.getUISkin("elementStone");
         addChild(this.yuansuIcon);
         this.nengliangIcon = UIManager.getUISkin("energy");
         addChild(this.nengliangIcon);
         this.emoyinziIcon = UIManager.getUISkin("devilson");
         addChild(this.emoyinziIcon);
         this.passLevel1Effect = AssetManager.getMc("passRedLevel");
         this.passLevel1Effect.visible = false;
         this.passLevel1Effect.gotoAndStop(1);
         addChild(this.passLevel1Effect);
         this.passLevel2Effect = AssetManager.getMc("passMonsterLevel");
         this.passLevel2Effect.visible = false;
         this.passLevel2Effect.gotoAndStop(1);
         addChild(this.passLevel2Effect);
         this.passLevel3Effect = AssetManager.getMc("passhunderLevel");
         this.passLevel3Effect.visible = false;
         this.passLevel3Effect.gotoAndStop(1);
         addChild(this.passLevel3Effect);
         this.passLevel4Effect = AssetManager.getMc("passFourLevel");
         this.passLevel4Effect.visible = false;
         this.passLevel4Effect.gotoAndStop(1);
         addChild(this.passLevel4Effect);
         this.passLevel5Effect = AssetManager.getMc("passFourLevel");
         this.passLevel5Effect.gotoAndStop(1);
         this.passLevel5Effect.visible = false;
         addChild(this.passLevel5Effect);
         this.setAlignRightUIPos();
         this.getAwardTip = new SmallLevelTip();
         this.getAwardTip.visible = false;
         addChild(this.getAwardTip);
         AppFacade.instance.registerMediator(new BigLevelMediator(this));
      }
      
      private function onClickFlexBtn(param1:MouseEvent) : void
      {
         var _loc2_:ImgButton = param1.target as ImgButton;
         switch(_loc2_)
         {
            case this.leftBtn:
               TweenLite.to(this.changeWin,0.2,{"x":Core.stgW - this.changeWin.width});
               this.leftBtn.visible = false;
               this.rightBtn.visible = true;
               break;
            case this.rightBtn:
               TweenLite.to(this.changeWin,0.2,{"x":Core.stgW + 250});
               this.leftBtn.visible = true;
               this.rightBtn.visible = false;
         }
      }
      
      public function setAlignRightUIPos() : void
      {
         if(Core.stgH > Core.baseStgH)
         {
            Core.stgH = 660;
         }
         if(Core.stgW > Core.baseStgW)
         {
            Core.stgW = 1260;
         }
         this.btnLeave.x = Core.stgW - 15 - this.btnLeave.width;
         this.formation.x = this.btnLeave.x - 15 - this.formation.width;
         this.partner.x = this.formation.x - 15 - this.partner.width;
         this.helpBtn.x = this.partner.x - 15 - this.helpBtn.width;
         this.tavernBtn.x = this.helpBtn.x - 15 - this.helpBtn.width;
         this.changeWin.x = Core.stgW - this.changeWin.width;
         this.changeWin.y = Core.stgH - 560;
         this.towerDese.x = this.changeWin.x - this.changeWin.width - 280;
         this.towerDese.y = Core.stgH - 570;
         this.bigLevel.x = this.towerDese.x - 310;
         this.bigLevel.y = Core.stgH - 330;
         this.getAward.x = this.towerDese.x - 35;
         this.getAward.y = Core.stgH - 80;
         this.getAward_Bg.x = this.towerDese.x - 68;
         this.getAward_Bg.y = Core.stgH - 97;
         this.shengyucishu.x = this.getAward.x + 130;
         this.shengyucishu.y = Core.stgH - 85;
         this.shengyucishuGold.x = this.getAward.x + 130;
         this.shengyucishuGold.y = Core.stgH - 70;
         this.costGlod.x = this.shengyucishu.x;
         this.costGlod.y = Core.stgH - 55;
         this.yuansuBg.x = this.shengyucishu.x + 160;
         this.yuansuBg.y = Core.stgH - 86;
         this.nengliangBg.x = this.yuansuBg.x;
         this.nengliangBg.y = Core.stgH - 64;
         this.emoyinziBg.x = this.yuansuBg.x;
         this.emoyinziBg.y = Core.stgH - 42;
         this.yuansuIcon.x = this.yuansuBg.x + 2;
         this.yuansuIcon.y = Core.stgH - 86;
         this.nengliangIcon.x = this.nengliangBg.x + 2;
         this.nengliangIcon.y = Core.stgH - 64;
         this.emoyinziIcon.x = this.nengliangBg.x + 2;
         this.emoyinziIcon.y = Core.stgH - 42;
         this.yuansuTxt.x = this.yuansuIcon.x + 15;
         this.yuansuTxt.y = Core.stgH - 86;
         this.nengliangTxt.x = this.nengliangIcon.x + 15;
         this.nengliangTxt.y = Core.stgH - 64;
         this.emoyinziTxt.x = this.emoyinziIcon.x + 15;
         this.emoyinziTxt.y = Core.stgH - 42;
         this.yuansu.x = this.yuansuTxt.x + 39;
         this.yuansu.y = Core.stgH - 86;
         this.nengliang.x = this.yuansu.x;
         this.nengliang.y = Core.stgH - 64;
         this.emoyinzi.x = this.yuansu.x;
         this.emoyinzi.y = Core.stgH - 42;
         this.hideBtn1.x = this.bigLevel.x - 15;
         this.hideBtn1.y = Core.stgH - 510;
         this.hideBtn2.x = this.bigLevel.x - 15;
         this.hideBtn2.y = Core.stgH - 435;
         this.hideBtn3.x = this.bigLevel.x - 15;
         this.hideBtn3.y = Core.stgH - 360;
         this.hideBtn4.x = this.bigLevel.x - 20;
         this.hideBtn4.y = Core.stgH - 285;
         this.hideBtn5.x = this.bigLevel.x - 20;
         this.hideBtn5.y = Core.stgH - 210;
         this.leftBtn.x = Core.stgW - 20;
         this.leftBtn.y = Core.stgH - 578;
         this.rightBtn.x = Core.stgW - 20;
         this.rightBtn.y = Core.stgH - 578;
         if(this.oneTower)
         {
            this.oneTower.x = this.bigLevel.x + 13;
            this.oneTower.y = Core.stgH - 510;
         }
         if(this.twoTower)
         {
            this.twoTower.x = this.bigLevel.x + 13;
            this.twoTower.y = Core.stgH - 435;
         }
         if(this.threeTower)
         {
            this.threeTower.x = this.bigLevel.x + 13;
            this.threeTower.y = Core.stgH - 360;
         }
         if(this.fourTower)
         {
            this.fourTower.x = this.bigLevel.x + 13;
            this.fourTower.y = Core.stgH - 285;
         }
         this.yuansu.width = 90;
         this.yuansu.autoSize = "center";
         this.nengliang.width = 90;
         this.nengliang.autoSize = "center";
         this.emoyinzi.width = 90;
         this.emoyinzi.autoSize = "center";
      }
   }
}

