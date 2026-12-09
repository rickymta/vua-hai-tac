package manlymodule.mvc.view.components
{
   import com.greensock.TweenLite;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import game.data.MainData;
   import game.data.dressRoom.HeroImageDressADT;
   import game.data.group.HeroDataUtil;
   import game.data.group.HeroDetailData;
   import game.data.openSwitch.OpenSwitchEnum;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.equipList.HeroStandAnimationWithToolTip;
   import game.modules.user.view.HeroNatureSkillData;
   import game.modules.user.view.HeroNatureSkillSlot;
   import manlymodule.mvc.view.utils.GL;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class StrengthenLayerComp extends PopUpWindow
   {
      
      public static const NAME:String = "manlymodule.mvc.view.components.StrengthenLayerComp";
      
      public var manlyHeroList:MyManlyHeroComp;
      
      private var standHeroModel:HeroStandAnimationWithToolTip;
      
      public var attBarCom:ManlyPropertyBarComp;
      
      public var defenseBarCom:ManlyPropertyBarComp;
      
      public var bloodBarCom:ManlyPropertyBarComp;
      
      public var territoryBarCom:ManlyPropertyBarComp;
      
      public var sawluBarCom:ManlyPropertyBarComp;
      
      public var confirmBtn:Button;
      
      public var resetBtn:Button;
      
      public var manlyHeroBtn:Button;
      
      public var attCurNum:int;
      
      public var attMaxNum:int;
      
      public var defCurNum:int;
      
      public var defMaxNum:int;
      
      public var bloodCurNum:int;
      
      public var bloodMaxNum:int;
      
      public var oldNumArr:Array = [];
      
      private var mLvlSkin1:UISkin;
      
      private var mLvlSkin:UISkin;
      
      private var xiuluoGradeSkin:UISkin;
      
      private var mLvlSkin2:UISkin;
      
      private var manlyIndexUI:UISkin;
      
      public var manlyNumLb:Label;
      
      private var attNameSkinLb:Label;
      
      private var defNameSkinLb:Label;
      
      private var bloodNameSkinLb:Label;
      
      private var territoryNameSkinLb:Label;
      
      private var sawluNameSkinLb:Label;
      
      public var dominnerNumArr:Array = [];
      
      public var territoryNumArr:Array = [];
      
      public var territoryLv:int;
      
      public var territoryCurNum:int;
      
      public var territoryMaxNum:int;
      
      public var sawluNumArr:Array = [];
      
      public var sawluLv:int;
      
      public var sawluCurNum:int;
      
      public var sawluMaxNum:int;
      
      public var userAttNum:int = 50;
      
      public var userDefNum:int = 100;
      
      public var userBloNum:int = 150;
      
      private var barX:int = 225;
      
      private var barY:int = 220;
      
      private var maskBg:UISkin;
      
      private var mBgDown:UISkin;
      
      private var mBgUp:UISkin;
      
      private var mBallX:int = 462;
      
      private var mBallY:int = 175;
      
      private var mGNumTxtX:int = 565;
      
      private var mGNumTxtY:int = 55;
      
      public var attGLvl:int;
      
      public var defGLvl:int;
      
      public var hpGLvl:int;
      
      public var sawluGLvl:int;
      
      public var mGradeNum:int;
      
      public var curHeroHtid:int;
      
      private var needGradeLb:Label;
      
      private var needHeroLevelGLb:Label;
      
      private var terriorTipsLb:Label;
      
      private var littleTS1:UISkin;
      
      private var littleTS2:UISkin;
      
      private var littleTS3:UISkin;
      
      private var littleTS4:UISkin;
      
      private var littleTS5:UISkin;
      
      private var mcTBall1:MovieClip;
      
      private var mcTBall2:MovieClip;
      
      private var mcTBall3:MovieClip;
      
      private var mcTBall4:MovieClip;
      
      private var mcTBall5:MovieClip;
      
      public var littleTxt1:Label;
      
      public var littleTxt2:Label;
      
      public var littleTxt3:Label;
      
      public var littleTxt4:Label;
      
      public var littleTxt5:Label;
      
      private var labelTell:Label;
      
      public var buttonSp:Sprite = new Sprite();
      
      public var attProValueLb:Label;
      
      public var defProValueLb:Label;
      
      public var hpProValueLb:Label;
      
      public var sawluProValueLb:Label;
      
      public var isAttchange:Boolean;
      
      public var isDefchange:Boolean;
      
      public var isHpchange:Boolean;
      
      public var isTerritorychange:Boolean;
      
      public var isSawluchange:Boolean;
      
      private var afterHidArr:Array = [];
      
      private var modelIdArr:Array = [];
      
      private var dominHeroModelIdArr:Array = [];
      
      public var addBloodNum:int;
      
      private var manlyBtnVis:Boolean;
      
      public var configNum:int;
      
      private var territoryLvSkin:UISkin;
      
      private var roleStand:Boolean = false;
      
      private var ballSp:UISprite;
      
      private var roleTerEffect:MovieClip;
      
      private var roleTerEffectBottom:MovieClip;
      
      private var maskBgPre:UISkin;
      
      private var maskBgAfter:UISkin;
      
      public var manlyBackBtn:ImgButton;
      
      public var backHeroData:HeroDetailData;
      
      private var curHeroNatureData:HeroNatureSkillData;
      
      public var natureSkillIcon:HeroNatureSkillSlot;
      
      public function StrengthenLayerComp()
      {
         super(750,500);
         this.isLive = true;
         this.initUI();
      }
      
      private function initUI() : void
      {
         this.maskBg = UIManager.getUISkin("manlyHeroBg");
         addChild(this.maskBg);
         this.maskBg.x = 10;
         this.maskBg.y = 55;
         this.maskBgPre = UIManager.getUISkin("manlyModelBg");
         addChild(this.maskBgPre);
         this.maskBgPre.x = 150;
         this.maskBgPre.y = 35;
         this.maskBgAfter = UIManager.getUISkin("manlyModelBtAfter");
         addChild(this.maskBgAfter);
         this.maskBgAfter.x = 150;
         this.maskBgAfter.y = 35;
         this.maskBgAfter.visible = false;
         this.initGradeLevel();
         this.ballSp = new UISprite();
         this.ballSp.x = 0;
         this.ballSp.y = 0;
         addChild(this.ballSp);
         this.manlyIndexUI = UIManager.getUISkin("ManlylittleTitle");
         addChild(this.manlyIndexUI);
         this.manlyIndexUI.x = 160;
         this.manlyIndexUI.y = 40;
         this.initlittleT();
         this.labelTell = new Label("",TextFormatLib.format_0xFFB932_12px);
         addChild(this.labelTell);
         this.labelTell.width = 100;
         this.labelTell.wordWrap = true;
         this.labelTell.multiline = true;
         this.labelTell.x = this.mBallX + 130;
         this.labelTell.y = this.mBallY - 15;
         this.manlyNumLb = new Label("0",TextFormatLib.format_0xffeb0d_16px);
         addChild(this.manlyNumLb);
         this.manlyNumLb.x = this.manlyIndexUI.x + 100;
         this.manlyNumLb.y = this.manlyIndexUI.y + 5;
         this.attNameSkinLb = new Label(Globalization.getString("ManlyModuleTxt.2"),TextFormatLib.format_0xffeb0d_12px);
         addChild(this.attNameSkinLb);
         this.attNameSkinLb.x = this.barX + 280;
         this.attNameSkinLb.y = this.barY + 12;
         this.defNameSkinLb = new Label(Globalization.getString("ManlyModuleTxt.3"),TextFormatLib.format_0x2ede4f_12px);
         addChild(this.defNameSkinLb);
         this.defNameSkinLb.x = this.barX + 280;
         this.defNameSkinLb.y = this.barY + 72;
         this.bloodNameSkinLb = new Label(Globalization.getString("ManlyModuleTxt.4"),TextFormatLib.format_0xfb3507_12px);
         addChild(this.bloodNameSkinLb);
         this.bloodNameSkinLb.x = this.barX + 280;
         this.bloodNameSkinLb.y = this.barY + 132;
         this.territoryNameSkinLb = new Label(Globalization.getString("manlyRoleHero.7"),TextFormatLib.format_0xf12bfd_12px);
         addChild(this.territoryNameSkinLb);
         this.territoryNameSkinLb.x = this.barX + 280;
         this.territoryNameSkinLb.y = 155;
         this.sawluNameSkinLb = new Label(GL.MANLYSAWLUTXT,TextFormatLib.format_0x207CED_12px);
         addChild(this.sawluNameSkinLb);
         this.sawluNameSkinLb.x = this.barX + 280;
         this.sawluNameSkinLb.y = 155;
         this.manlyHeroList = new MyManlyHeroComp();
         addChild(this.manlyHeroList);
         this.manlyHeroList.x = 5;
         this.manlyHeroList.y = 35;
         this.standHeroModel = new HeroStandAnimationWithToolTip();
         this.standHeroModel.x = 275;
         this.standHeroModel.y = 120;
         this.natureSkillIcon = new HeroNatureSkillSlot();
         this.natureSkillIcon.x = 395;
         this.natureSkillIcon.y = 165;
         this.attBarCom = new ManlyPropertyBarComp(3,Globalization.getString("ManlyModuleTxt.6"),"ManlymGrade1","ManlymGrade0");
         this.attBarCom.x = this.barX + 280;
         this.attBarCom.y = this.barY + 20;
         addChild(this.attBarCom);
         this.defenseBarCom = new ManlyPropertyBarComp(1,Globalization.getString("ManlyModuleTxt.7"),"ManlymGrade1","ManlymGrade0");
         this.defenseBarCom.x = this.barX + 280;
         this.defenseBarCom.y = this.barY + 80;
         addChild(this.defenseBarCom);
         this.bloodBarCom = new ManlyPropertyBarComp(2,Globalization.getString("ManlyModuleTxt.5"),"ManlymGrade1","ManlymGrade0");
         this.bloodBarCom.x = this.barX + 280;
         this.bloodBarCom.y = this.barY + 140;
         addChild(this.bloodBarCom);
         this.territoryBarCom = new ManlyPropertyBarComp(0,Globalization.getString(""),"ManlymGrade1","ManlymGrade0");
         this.territoryBarCom.x = this.barX + 280;
         this.territoryBarCom.y = this.barY - 52;
         addChild(this.territoryBarCom);
         this.sawluBarCom = new ManlyPropertyBarComp(4,Globalization.getString("ManlyModuleTxt.5"),"ManlymGrade1","ManlymGrade0");
         this.sawluBarCom.x = this.barX + 280;
         this.sawluBarCom.y = this.barY - 52;
         addChild(this.sawluBarCom);
         this.resetBtn = new Button(Globalization.getString("ManlyModuleTxt.8"),null,70,UIManager.getMultiUISkin("btn_topMenu"));
         this.resetBtn.setTextOffset(0,-2);
         this.resetBtn.name = "reset";
         this.resetBtn.x = 100 - 18;
         this.buttonSp.addChild(this.resetBtn);
         this.confirmBtn = new Button(Globalization.getString("ManlyModuleTxt.9"),null,70,UIManager.getMultiUISkin("btn_topMenu"));
         this.confirmBtn.setTextOffset(0,-2);
         this.confirmBtn.name = "confirm";
         this.buttonSp.addChild(this.confirmBtn);
         addChild(this.buttonSp);
         this.buttonSp.x = this.bloodBarCom.x;
         this.buttonSp.y = this.bloodBarCom.y + 60;
         this.needGradeLb = new Label("",TextFormatLib.format_0xFFF600_12px);
         this.needGradeLb.x = 210;
         this.needGradeLb.y = this.bloodBarCom.y + 60 - 17;
         addChild(this.needGradeLb);
         this.terriorTipsLb = new Label(Globalization.getString("manlyRoleHero.4"),TextFormatLib.format_0xFFF600_12px);
         this.terriorTipsLb.x = 210;
         this.terriorTipsLb.y = this.needGradeLb.y + 20;
         addChild(this.terriorTipsLb);
         this.needHeroLevelGLb = new Label("",TextFormatLib.format_0xFFF600_12px);
         this.needHeroLevelGLb.x = this.needGradeLb.x;
         this.needHeroLevelGLb.y = this.bloodBarCom.y + 60;
         addChild(this.needHeroLevelGLb);
         this.attProValueLb = new Label("",TextFormatLib.format_0xFFB932_12px);
         this.attProValueLb.x = this.attBarCom.x + 15;
         this.attProValueLb.y = this.attBarCom.y + 23;
         addChild(this.attProValueLb);
         this.defProValueLb = new Label("",TextFormatLib.format_0xFFB932_12px);
         this.defProValueLb.x = this.defenseBarCom.x + 15;
         this.defProValueLb.y = this.defenseBarCom.y + 23;
         addChild(this.defProValueLb);
         this.hpProValueLb = new Label("",TextFormatLib.format_0xFFB932_12px);
         this.hpProValueLb.x = this.bloodBarCom.x + 15;
         this.hpProValueLb.y = this.bloodBarCom.y + 23;
         addChild(this.hpProValueLb);
         this.sawluProValueLb = new Label("",TextFormatLib.format_0xFFB932_12px);
         this.sawluProValueLb.x = this.sawluBarCom.x + 15;
         this.sawluProValueLb.y = this.sawluBarCom.y + 23;
         addChild(this.sawluProValueLb);
         this.manlyHeroBtn = new Button(Globalization.getString("ManlyModuleTxt.13"),null,70,UIManager.getMultiUISkin("btn_topMenu"));
         this.manlyHeroBtn.x = this.needGradeLb.x + 195;
         this.manlyHeroBtn.y = this.needGradeLb.y;
         this.manlyHeroBtn.setTextOffset(0,-2);
         addChild(this.manlyHeroBtn);
         this.manlyHeroBtn.visible = false;
         this.manlyBackBtn = new ImgButton(UIManager.getMultiUISkin("manlyBackBtnModule"));
         this.manlyBackBtn.x = this.manlyHeroBtn.x + 250;
         this.manlyBackBtn.y = this.manlyHeroBtn.y - 20;
         addChild(this.manlyBackBtn);
         this.proNumArr();
         this.initManlyHeroArr();
         this.refreshHeroListAddHero();
         this.layout();
      }
      
      public function refreshHeroListAddHero() : void
      {
         var _loc1_:Array = [];
         if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step60))
         {
            _loc1_ = MainData.getInstance().groupData.list;
         }
         else
         {
            _loc1_ = MainData.getInstance().groupData.heroListWithoutRoleHero;
         }
         this.manlyHeroList.firstModeId = 0;
         this.manlyHeroList.setData(_loc1_);
         if(this.manlyHeroList.firstModeId != 0)
         {
            this.refreshModle(this.manlyHeroList.firstModeId);
         }
      }
      
      private function initlittleT() : void
      {
         this.mcTBall1 = addChild(AssetManager.getMc("manlymodule.PropertySmall0")) as MovieClip;
         this.mcTBall1.x = 160;
         this.mcTBall1.y = this.manlyIndexUI.y + 28;
         addChild(this.mcTBall1);
         this.mcTBall2 = addChild(AssetManager.getMc("manlymodule.PropertySmall1")) as MovieClip;
         this.mcTBall2.x = this.mcTBall1.x;
         this.mcTBall2.y = this.mcTBall1.y + 25;
         addChild(this.mcTBall2);
         this.mcTBall3 = addChild(AssetManager.getMc("manlymodule.PropertySmall2")) as MovieClip;
         this.mcTBall3.x = this.mcTBall1.x + 1;
         this.mcTBall3.y = this.mcTBall2.y + 25;
         addChild(this.mcTBall3);
         this.mcTBall4 = addChild(AssetManager.getMc("manlymodule.PropertySmall3")) as MovieClip;
         this.mcTBall4.x = this.mcTBall1.x + 2;
         this.mcTBall4.y = this.mcTBall3.y + 25;
         addChild(this.mcTBall4);
         this.mcTBall5 = addChild(AssetManager.getMc("manlymodule.PropertySmall4")) as MovieClip;
         this.mcTBall5.x = this.mcTBall1.x + 8;
         this.mcTBall5.y = this.mcTBall3.y + 31;
         addChild(this.mcTBall5);
         this.littleTS1 = UIManager.getUISkin("ManlylittleT1");
         this.littleTS1.x = this.mcTBall1.x + 25;
         this.littleTS1.y = this.mcTBall1.y;
         addChild(this.littleTS1);
         this.littleTS2 = UIManager.getUISkin("ManlylittleT2");
         this.littleTS2.x = this.mcTBall2.x + 25;
         this.littleTS2.y = this.mcTBall2.y;
         addChild(this.littleTS2);
         this.littleTS3 = UIManager.getUISkin("ManlylittleT3");
         this.littleTS3.x = this.mcTBall3.x + 25;
         this.littleTS3.y = this.mcTBall3.y;
         addChild(this.littleTS3);
         this.littleTS4 = UIManager.getUISkin("ManlylittleT4");
         this.littleTS4.x = this.mcTBall4.x + 16;
         this.littleTS4.y = this.mcTBall4.y - 7;
         addChild(this.littleTS4);
         this.littleTS5 = UIManager.getUISkin("ManlylittleT5");
         this.littleTS5.x = this.mcTBall5.x + 7;
         this.littleTS5.y = this.mcTBall5.y - 17;
         addChild(this.littleTS5);
         this.littleTxt1 = new Label("",TextFormatLib.format_0xffeb0d_14px);
         addChild(this.littleTxt1);
         this.littleTxt1.x = this.littleTS1.x + 75;
         this.littleTxt1.y = this.littleTS1.y + 3;
         this.littleTxt2 = new Label("",TextFormatLib.format_0x39fe47_14px);
         addChild(this.littleTxt2);
         this.littleTxt2.x = this.littleTS2.x + 75;
         this.littleTxt2.y = this.littleTS2.y + 3;
         this.littleTxt3 = new Label("",TextFormatLib.format_0xc1263f_14px);
         addChild(this.littleTxt3);
         this.littleTxt3.x = this.littleTS3.x + 74;
         this.littleTxt3.y = this.littleTS3.y + 3;
         this.littleTxt4 = new Label("",TextFormatLib.format_0xf12bfd_14px);
         addChild(this.littleTxt4);
         this.littleTxt4.x = this.littleTS4.x + 82;
         this.littleTxt4.y = this.littleTS4.y + 10;
         this.littleTxt5 = new Label("",TextFormatLib.format_0x207CED_14px);
         addChild(this.littleTxt5);
         this.littleTxt5.x = this.littleTS4.x + 82;
         this.littleTxt5.y = this.littleTS4.y + 12;
      }
      
      private function initdominner() : Array
      {
         var _loc4_:int = 0;
         var _loc1_:int = int(MainData.getInstance().manlyData.oneManlyHeroArr.length);
         var _loc2_:Array = [];
         var _loc3_:int = 0;
         while(_loc3_ < _loc1_)
         {
            _loc4_ = int(MainData.getInstance().manlyData.oneManlyHeroArr[_loc3_]);
            _loc2_.push(_loc4_);
            _loc3_++;
         }
         return _loc2_;
      }
      
      private function initModelIdArr() : Array
      {
         var _loc1_:Array = MainData.getInstance().groupData.heroListWithoutRoleHero;
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_.length)
         {
            this.modelIdArr.push(int(HeroDataUtil.indexHeroModelID(_loc1_[_loc2_].htid)));
            _loc2_++;
         }
         return this.modelIdArr;
      }
      
      private function initGradeLevel() : void
      {
         this.mLvlSkin = UIManager.getUISkin("ManlyNumTxt");
         addChild(this.mLvlSkin);
         this.mLvlSkin.x = this.mGNumTxtX;
         this.mLvlSkin.y = this.mGNumTxtY;
         this.xiuluoGradeSkin = UIManager.getUISkin("xiuluoGrade");
         this.xiuluoGradeSkin.x = this.mLvlSkin.x - 150;
         this.xiuluoGradeSkin.y = this.mLvlSkin.y - 3;
         addChild(this.xiuluoGradeSkin);
         this.xiuluoGradeSkin.visible = false;
         this.mLvlSkin1 = UIManager.getUISkin("ManlyNum0");
         addChild(this.mLvlSkin1);
         this.mLvlSkin1.x = this.mGNumTxtX - 50;
         this.mLvlSkin1.y = this.mLvlSkin.y;
         this.mLvlSkin2 = UIManager.getUISkin("ManlyNum1");
         addChild(this.mLvlSkin2);
         this.mLvlSkin2.x = this.mGNumTxtX - 25;
         this.mLvlSkin2.y = this.mLvlSkin.y;
      }
      
      private function initBall(param1:int, param2:int, param3:int) : void
      {
         var curMaxNum:int;
         var t:int;
         var yBallPoint:Function;
         var lastSkin:UISkin = null;
         var curSkin:UISkin = null;
         var ballNum:int = 0;
         var curT:int = 0;
         var curleftNum:int = param1;
         var currightNum:int = param2;
         var curGrade:int = param3;
         var littSkinNum:int = 0;
         if(this.roleStand)
         {
            this.mBallY = 175 - 40;
            if(this.labelTell != null)
            {
               this.labelTell.width = 240;
               this.labelTell.x = 462 + 48;
               this.labelTell.y = this.mBallY + 63 + 10;
               this.territoryBarCom.visible = true;
               this.sawluBarCom.visible = false;
            }
         }
         else if(MainData.getInstance().manlyData.manlyLv == 0)
         {
            this.mBallY = 175;
            if(this.labelTell != null)
            {
               this.labelTell.width = 100;
               this.labelTell.x = 462 + 130;
               this.labelTell.y = this.mBallY - 15;
               this.territoryBarCom.visible = false;
               this.sawluBarCom.visible = false;
            }
         }
         else
         {
            this.mBallY = 175 - 40;
            if(this.labelTell != null)
            {
               this.labelTell.width = 240;
               this.labelTell.x = 462 + 48;
               this.labelTell.y = this.mBallY + 63 + 10;
               this.territoryBarCom.visible = false;
               this.sawluBarCom.visible = true;
            }
         }
         curMaxNum = 0;
         if(curleftNum == 0)
         {
            littSkinNum = 1;
            curMaxNum = 10;
         }
         else if(curleftNum == 1)
         {
            if(currightNum == 0)
            {
               littSkinNum = 1;
               curMaxNum = 10;
            }
            else
            {
               littSkinNum = 11;
               curMaxNum = 20;
            }
         }
         else if(curleftNum == 2)
         {
            if(currightNum == 0)
            {
               littSkinNum = 11;
               curMaxNum = 20;
            }
            else
            {
               littSkinNum = 21;
               curMaxNum = 30;
            }
         }
         else if(curleftNum == 3)
         {
            if(currightNum == 0)
            {
               littSkinNum = 21;
               curMaxNum = 30;
            }
            else
            {
               littSkinNum = 31;
               curMaxNum = 40;
            }
         }
         else if(curleftNum == 4)
         {
            if(currightNum == 0)
            {
               littSkinNum = 31;
               curMaxNum = 40;
            }
            else
            {
               littSkinNum = 41;
               curMaxNum = 50;
            }
         }
         else if(curleftNum == 5)
         {
            if(currightNum == 0)
            {
               littSkinNum = 41;
               curMaxNum = 50;
            }
            else
            {
               littSkinNum = 51;
               curMaxNum = 60;
            }
         }
         else if(curleftNum == 6)
         {
            if(currightNum == 0)
            {
               littSkinNum = 51;
               curMaxNum = 60;
            }
            else
            {
               littSkinNum = 61;
               curMaxNum = 70;
            }
         }
         t = littSkinNum;
         while(t <= curMaxNum)
         {
            if(t <= curGrade)
            {
               ballNum = t % 10;
               curSkin = UIManager.getUISkin("Manlygrade" + ballNum + "Ball");
            }
            else
            {
               curSkin = UIManager.getUISkin("mGradeBg");
            }
            if(t % 10 == 1)
            {
               curSkin.x = this.mBallX;
               curSkin.y = this.mBallY;
               this.ballSp.addChild(curSkin);
               lastSkin = curSkin;
            }
            else
            {
               yBallPoint = function(param1:int, param2:int):void
               {
                  if(MainData.getInstance().manlyData.manlyLv == 0)
                  {
                     if(roleStand)
                     {
                        curSkin.y = lastSkin.y - param1;
                     }
                     else
                     {
                        curSkin.y = lastSkin.y - param2;
                     }
                  }
                  else
                  {
                     curSkin.y = lastSkin.y - param1;
                  }
                  lastSkin = curSkin;
               };
               curSkin.x = lastSkin.x + 25;
               curT = t % 10;
               switch(curT)
               {
                  case 2:
                     yBallPoint(3,8);
                     break;
                  case 3:
                     yBallPoint(4,10);
                     break;
                  case 4:
                     yBallPoint(5,17);
                     break;
                  case 5:
                     yBallPoint(6,20);
                     break;
                  case 6:
                     yBallPoint(7,18);
                     break;
                  case 7:
                     yBallPoint(8,13);
                     break;
                  case 8:
                     yBallPoint(9,10);
                     break;
                  case 9:
                     yBallPoint(7,7);
                     break;
                  case 0:
                     yBallPoint(7,7);
               }
               this.ballSp.addChild(curSkin);
            }
            t++;
         }
      }
      
      private function proNumArr() : void
      {
         var gradeNum:int = 0;
         var territoryNum:int = 0;
         var sawluNum:int = 0;
         var n:int = 0;
         while(n < XmlManager.manlyPropertyXML.children().length())
         {
            gradeNum = int(XmlManager.manlyPropertyXML.children().(@id == n).attribute("upgradeNeed"));
            territoryNum = int(XmlManager.manlyPropertyXML.children().(@id == n).attribute("DomineerUpgrade"));
            sawluNum = int(XmlManager.manlyPropertyXML.children().(@id == n).attribute("AshuraUpgrade"));
            this.territoryNumArr.push(territoryNum);
            this.dominnerNumArr.push(gradeNum);
            this.sawluNumArr.push(sawluNum);
            n++;
         }
      }
      
      private function initManlyHeroArr() : void
      {
         var afterid:int = 0;
         var curid:int = 0;
         var oneManlyArr:Array = [];
         oneManlyArr = MainData.getInstance().manlyData.oneManlyHeroArr;
         var t:int = 0;
         while(t < oneManlyArr.length)
         {
            afterid = int(XmlManager.manlyHeroXML.children().(@needHeroTid == oneManlyArr[t]).attribute("afterTransferTid"));
            curid = int(XmlManager.manlyHeroXML.children().(@needHeroTid == oneManlyArr[t]).attribute("modelId"));
            this.afterHidArr.push(afterid);
            this.dominHeroModelIdArr.push(curid);
            t++;
         }
      }
      
      public function getProValue(param1:Object) : String
      {
         var proId:int = 0;
         var value:Number = NaN;
         var t:* = undefined;
         var curValueStr:String = null;
         var isPercentClass:int = 0;
         var valueStr:String = null;
         var repSpaceStr:String = null;
         var str:String = null;
         var proOb:Object = param1;
         var _loc3_:int = 0;
         var _loc4_:* = proOb;
         for(t in _loc4_)
         {
            proId = int(t);
            value = Number(proOb[t]);
         }
         curValueStr = XmlManager.affixConf.children().(@id == proId).attribute("print");
         isPercentClass = int(XmlManager.affixConf.children().(@id == proId).attribute("class"));
         if(isPercentClass == 1)
         {
            valueStr = (value / 100).toFixed(2);
            repSpaceStr = curValueStr.replace(/([ 　]{1})/g,"");
            str = repSpaceStr.replace("{s}",valueStr);
            return str;
         }
         repSpaceStr = curValueStr.replace(/([ 　]{1})/g,"");
         str = repSpaceStr.replace("{s}",value);
         return str;
      }
      
      public function mcPlay(param1:Array) : void
      {
         var _loc2_:MovieClip = null;
         var _loc3_:Array = null;
         var _loc4_:Number = NaN;
         var _loc5_:int = 0;
         if(param1.length)
         {
            _loc3_ = param1;
            _loc5_ = 0;
            while(_loc5_ < _loc3_.length)
            {
               _loc2_ = addChild(AssetManager.getMc("manlymodule.PropertySmall" + _loc3_[_loc5_])) as MovieClip;
               switch(_loc3_[_loc5_])
               {
                  case 0:
                     _loc2_.x = this.mcTBall1.x;
                     _loc2_.y = this.mcTBall1.y;
                     _loc4_ = Number(this.attBarCom.y);
                     break;
                  case 1:
                     _loc2_.x = this.mcTBall2.x;
                     _loc2_.y = this.mcTBall2.y;
                     _loc4_ = Number(this.defenseBarCom.y);
                     break;
                  case 2:
                     _loc2_.x = this.mcTBall3.x;
                     _loc2_.y = this.mcTBall3.y;
                     _loc4_ = Number(this.bloodBarCom.y);
                     break;
                  case 3:
                     _loc2_.x = this.mcTBall4.x;
                     _loc2_.y = this.mcTBall4.y;
                     _loc4_ = Number(this.territoryBarCom.y);
                     break;
                  case 4:
                     _loc2_.x = this.mcTBall5.x;
                     _loc2_.y = this.mcTBall5.y;
                     _loc4_ = Number(this.sawluBarCom.y);
               }
               TweenLite.to(_loc2_,0.8 + _loc5_ * 0.2,{
                  "delay":0,
                  "x":500,
                  "y":_loc4_,
                  "onComplete":this._onCompleteProperty,
                  "onCompleteParams":[_loc2_]
               });
               _loc5_++;
            }
         }
      }
      
      private function _onCompleteProperty(param1:MovieClip) : void
      {
         if(Boolean(param1) && Boolean(param1.parent))
         {
            param1.parent.removeChild(param1);
         }
      }
      
      public function changeBtnEnabel(param1:Boolean) : void
      {
         this.confirmBtn.enabled = param1;
         this.resetBtn.enabled = param1;
      }
      
      private function htidJudeZero(param1:Boolean) : void
      {
         if(this.attBarCom)
         {
            if(param1)
            {
               this.attBarCom.pusBtn.enabled = true;
               this.attBarCom.maxBtn.enabled = true;
            }
            else
            {
               this.attBarCom.pusBtn.enabled = false;
               this.attBarCom.maxBtn.enabled = false;
            }
         }
         if(this.defenseBarCom)
         {
            if(param1)
            {
               this.defenseBarCom.pusBtn.enabled = true;
               this.defenseBarCom.maxBtn.enabled = true;
            }
            else
            {
               this.defenseBarCom.pusBtn.enabled = false;
               this.defenseBarCom.maxBtn.enabled = false;
            }
         }
         if(this.bloodBarCom)
         {
            if(param1)
            {
               this.bloodBarCom.pusBtn.enabled = true;
               this.bloodBarCom.maxBtn.enabled = true;
            }
            else
            {
               this.bloodBarCom.pusBtn.enabled = false;
               this.bloodBarCom.maxBtn.enabled = false;
            }
         }
         if(this.confirmBtn)
         {
            if(!param1)
            {
               this.confirmBtn.enabled = false;
            }
         }
         if(this.resetBtn)
         {
            if(!param1)
            {
               this.resetBtn.enabled = false;
            }
         }
         if(this.mLvlSkin2)
         {
            if(param1)
            {
               this.mLvlSkin2.visible = true;
            }
            else
            {
               this.mLvlSkin2.visible = false;
            }
         }
      }
      
      private function changeVisible(param1:Boolean) : void
      {
         this.littleTxt4.visible = param1;
         this.littleTS4.visible = param1;
         this.mcTBall4.visible = param1;
         this.territoryNameSkinLb.visible = param1;
         this.terriorTipsLb.visible = param1;
         if(Boolean(this.territoryLvSkin) && Boolean(this.territoryLvSkin.parent) && !param1)
         {
            this.territoryLvSkin.parent.removeChild(this.territoryLvSkin);
         }
         if(this.roleStand)
         {
            this.sawluBarCom.visible = !param1;
            this.littleTxt5.visible = !param1;
            this.littleTS5.visible = !param1;
            this.mcTBall5.visible = !param1;
            this.sawluNameSkinLb.visible = !param1;
         }
         if(MainData.getInstance().manlyData.manlyLv != 0)
         {
            this.sawluBarCom.visible = !param1;
            this.littleTxt5.visible = !param1;
            this.littleTS5.visible = !param1;
            this.mcTBall5.visible = !param1;
            this.sawluNameSkinLb.visible = !param1;
         }
         else if(!this.roleStand)
         {
            this.sawluBarCom.visible = param1;
            this.littleTxt5.visible = param1;
            this.littleTS5.visible = param1;
            this.mcTBall5.visible = param1;
            this.sawluNameSkinLb.visible = param1;
         }
      }
      
      public function refreshModle(param1:uint) : void
      {
         var talentId:int;
         var xmlSkillUp:XML;
         var curData:HeroDetailData = null;
         var data:HeroDetailData = null;
         var heroManlyLvl:int = 0;
         var heroNeedLv:int = 0;
         var curModelId:int = 0;
         var curSkinNum:int = 0;
         var terrLvl:int = 0;
         var htidDomArr:Array = null;
         var terrorLv:int = 0;
         var curLv:int = 0;
         var configManlyLvl:int = 0;
         var lvlStr:String = null;
         var skin:String = null;
         var bgId:int = 0;
         var bgSkin:String = null;
         var arrIdx:int = 0;
         var attLvl:int = 0;
         var defLvl:int = 0;
         var hpLvl:int = 0;
         var sawluLvl:int = 0;
         var manlyNum:int = 0;
         var attStr:String = null;
         var attStr1:String = null;
         var skindef:String = null;
         var defStr:String = null;
         var defIdx:int = 0;
         var defStr1:String = null;
         var skinhp:String = null;
         var hpStr:String = null;
         var hpIdx:int = 0;
         var hpStr1:String = null;
         var skinsawlu:String = null;
         var sawluStr:String = null;
         var sawluIdx:int = 0;
         var sawluStr1:String = null;
         var imageDress:Array = null;
         var tempId:String = null;
         var dressMaterialName:String = null;
         var atk:int = 0;
         var htid:uint = param1;
         this.xiuluoGradeSkin.visible = false;
         if(MainData.getInstance().manlyData.manlyLv == 0)
         {
            this.maskBgPre.visible = true;
            this.maskBgAfter.visible = false;
         }
         else
         {
            if(MainData.getInstance().manlyData.judeAfterTwoManlyHero(htid))
            {
               this.maskBgPre.visible = false;
               this.maskBgAfter.visible = true;
            }
            else
            {
               this.maskBgPre.visible = true;
               this.maskBgAfter.visible = false;
            }
            if(Boolean(MainData.getInstance().manlyData.judeAfterOneManlyHero(htid)) || Boolean(MainData.getInstance().manlyData.judeAfterTwoManlyHero(htid)))
            {
               this.xiuluoGradeSkin.visible = true;
            }
         }
         if(Boolean(this.roleTerEffect) && Boolean(this.roleTerEffect.parent))
         {
            this.roleTerEffect.parent.removeChild(this.roleTerEffect);
         }
         if(Boolean(this.roleTerEffectBottom) && Boolean(this.roleTerEffectBottom.parent))
         {
            this.roleTerEffectBottom.parent.removeChild(this.roleTerEffectBottom);
         }
         if(Boolean(this.standHeroModel) && Boolean(this.standHeroModel.parent))
         {
            this.standHeroModel.parent.removeChild(this.standHeroModel);
         }
         this.standHeroModel = new HeroStandAnimationWithToolTip();
         this.standHeroModel.x = 275;
         this.standHeroModel.y = 120;
         if(Boolean(this.natureSkillIcon) && Boolean(this.natureSkillIcon.parent))
         {
            this.natureSkillIcon.parent.removeChild(this.natureSkillIcon);
         }
         this.natureSkillIcon = new HeroNatureSkillSlot();
         this.natureSkillIcon.x = 395;
         this.natureSkillIcon.y = 165;
         if(MainData.getInstance().groupData.roleModle.htid == htid)
         {
            this.roleStand = true;
            this.changeVisible(true);
            this.manlyBackBtn.visible = false;
            terrLvl = int(MainData.getInstance().groupData.roleModle.territoryLv);
            if(terrLvl != 0)
            {
               if(Boolean(this.territoryLvSkin) && Boolean(this.territoryLvSkin.parent))
               {
                  this.territoryLvSkin.parent.removeChild(this.territoryLvSkin);
               }
               this.territoryLvSkin = UIManager.getUISkin("ManlyTerrortory" + terrLvl);
               this.territoryLvSkin.x = this.standHeroModel.x + 10;
               this.territoryLvSkin.y = this.standHeroModel.y + 235;
               addChild(this.territoryLvSkin);
               this.roleTerEffect = new MovieClip();
               this.roleTerEffect = AssetManager.getMc("roleManlyEffect" + terrLvl);
               this.roleTerEffect.x = this.standHeroModel.x + 60;
               this.roleTerEffect.y = this.standHeroModel.y + 220;
               this.roleTerEffect.mouseEnabled = false;
               this.roleTerEffectBottom = new MovieClip();
               this.roleTerEffectBottom = AssetManager.getMc("roleManlyEffect" + terrLvl + "_bottom");
               this.roleTerEffectBottom.x = this.standHeroModel.x + 60;
               this.roleTerEffectBottom.y = this.standHeroModel.y + 220;
               this.roleTerEffectBottom.mouseEnabled = false;
            }
         }
         else
         {
            this.roleStand = false;
            this.changeVisible(false);
            this.manlyBackBtn.visible = true;
         }
         if(Boolean(this.roleTerEffectBottom) && this.roleStand)
         {
            addChild(this.roleTerEffectBottom);
         }
         addChild(this.standHeroModel);
         addChild(this.natureSkillIcon);
         if(this.curHeroNatureData != null)
         {
            this.curHeroNatureData = null;
         }
         talentId = 0;
         xmlSkillUp = XmlManager.heroTalentUpXml.elements().(@heroId == htid)[0];
         this.curHeroHtid = htid;
         if(MainData.getInstance().tavernData.hasHero(htid))
         {
            curData = MainData.getInstance().tavernData.getHeroInfo(htid);
         }
         else if(MainData.getInstance().groupData.hasHeroByHtid(htid))
         {
            curData = MainData.getInstance().groupData.indexHeroByHtid(htid);
         }
         if(xmlSkillUp != null)
         {
            if(curData.skillLevel > 1)
            {
               talentId = int(xmlSkillUp.@["idLevel_" + String(curData.skillLevel)]);
            }
            else
            {
               talentId = int(XmlManager.heroTemplete.children().(@htid == htid).attribute("talentId"));
            }
         }
         if(talentId != 0)
         {
            this.curHeroNatureData = new HeroNatureSkillData();
            this.curHeroNatureData.setInfo(htid,talentId);
            this.natureSkillIcon.setData(this.curHeroNatureData);
            this.natureSkillIcon.visible = true;
         }
         else
         {
            this.natureSkillIcon.visible = false;
         }
         if(Boolean(this.roleTerEffect) && this.roleStand)
         {
            addChild(this.roleTerEffect);
         }
         this.standHeroModel.y = 140;
         this.deleteBall();
         if(htid == 0)
         {
            this.resetBallAndNum();
            this.htidJudeZero(false);
            return;
         }
         this.htidJudeZero(true);
         this.manlyBtnVis = false;
         this.configNum = int(XmlManager.domineer.children().attribute("baqizhishuRatio"));
         heroManlyLvl = int(XmlManager.manlyHeroXML.children().(@needHeroTid == htid).attribute("needDomineerlevel"));
         heroNeedLv = int(XmlManager.manlyHeroXML.children().(@needHeroTid == htid).attribute("needHeroLevel"));
         curModelId = int(HeroDataUtil.indexHeroModelID(htid));
         if(this.afterHidArr.indexOf(htid) != -1 || Boolean(MainData.getInstance().manlyData.judeAfterTwoManlyHero(htid)))
         {
            this.needGradeLb.text = "";
            this.needHeroLevelGLb.text = "";
            this.manlyHeroBtn.visible = false;
            this.manlyBtnVis = true;
            if(MainData.getInstance().manlyData.judeTwoManlyHero(htid))
            {
               this.needGradeLb.text = StringUtil.substitute(Globalization.getString("ManlyModuleTxt.31"),heroManlyLvl);
               this.manlyHeroBtn.visible = false;
               this.manlyBtnVis = false;
            }
         }
         else
         {
            if(this.dominHeroModelIdArr.indexOf(curModelId) != -1)
            {
               htidDomArr = this.initdominner();
               if(htidDomArr.indexOf(htid) != -1)
               {
                  this.needGradeLb.text = StringUtil.substitute(Globalization.getString("ManlyModuleTxt.10"),heroManlyLvl);
               }
               else
               {
                  this.needGradeLb.text = Globalization.getString("ManlyModuleTxt.11");
                  this.manlyHeroBtn.visible = false;
                  this.manlyBtnVis = true;
               }
            }
            else
            {
               this.needGradeLb.text = Globalization.getString("ManlyModuleTxt.12");
               this.manlyHeroBtn.visible = false;
               this.manlyBtnVis = true;
            }
            if(heroNeedLv != 0)
            {
               this.needHeroLevelGLb.text = StringUtil.substitute(Globalization.getString("manlyHeroNeedLv.1"),heroNeedLv);
            }
            else
            {
               this.needHeroLevelGLb.text = "";
            }
            if(MainData.getInstance().manlyData.judeTwoManlyHero(htid))
            {
               this.needGradeLb.text = StringUtil.substitute(Globalization.getString("ManlyModuleTxt.31"),heroManlyLvl);
               this.manlyHeroBtn.visible = false;
               this.manlyBtnVis = false;
            }
            else
            {
               this.manlyHeroBtn.visible = false;
            }
         }
         if(this.roleStand)
         {
            terrorLv = int(MainData.getInstance().groupData.roleModle.territoryLv);
            curLv = terrorLv + 1;
            if(curLv > XmlManager.domineerLeaderXml.children().length())
            {
               curLv = int(XmlManager.domineerLeaderXml.children().length());
               this.needGradeLb.visible = false;
            }
            else
            {
               configManlyLvl = int(XmlManager.domineerLeaderXml.children().(@id == curLv).attribute("needDomineerlevel"));
               lvlStr = StringUtil.substitute(Globalization.getString("manlyRoleHero.6"),configManlyLvl);
               this.needGradeLb.text = lvlStr;
            }
         }
         else
         {
            this.needGradeLb.visible = true;
         }
         this.curHeroHtid = htid;
         if(MainData.getInstance().tavernData.hasHero(htid))
         {
            data = MainData.getInstance().tavernData.getHeroInfo(htid);
         }
         else if(MainData.getInstance().groupData.hasHeroByHtid(htid))
         {
            data = MainData.getInstance().groupData.indexHeroByHtid(htid);
         }
         this.backHeroData = data;
         curSkinNum = 0;
         if(data != null)
         {
            if(this.roleStand)
            {
               this.sawluBarCom.visible = false;
               this.sawluProValueLb.visible = false;
               this.sawluNameSkinLb.visible = false;
               this.territoryLv = data.hakiInfo.master.level;
               this.territoryNameSkinLb.text = Globalization.getString("manlyRoleHero.7") + " Lv " + this.territoryLv;
               if(this.territoryLv >= 1)
               {
                  if(Boolean(this.territoryBarCom) && Boolean(this.territoryBarCom.parent))
                  {
                     this.territoryBarCom.parent.removeChild(this.territoryBarCom);
                  }
                  curSkinNum = int(this.territoryLv % 10);
                  skin = "ManlymGrade" + (curSkinNum + 1);
                  bgId = this.territoryLv - 1;
                  if(bgId == 0)
                  {
                     bgSkin = "ManlymGrade0";
                  }
                  else
                  {
                     bgSkin = "ManlymGrade0";
                  }
                  this.territoryBarCom = new ManlyPropertyBarComp(0,"",skin,bgSkin);
                  this.territoryBarCom.x = this.barX + 280;
                  this.territoryBarCom.y = this.barY - 52;
                  addChild(this.territoryBarCom);
                  if(attStr == "")
                  {
                  }
                  arrIdx = this.territoryLv - 1;
                  this.territoryCurNum = data.hakiInfo.master.expe;
                  this.territoryMaxNum = this.territoryNumArr[arrIdx];
                  this.territoryBarCom.proValueLb.text = this.territoryCurNum + "/" + this.territoryMaxNum;
                  this.territoryBarCom.proBar.proValueArr = this.territoryNumArr;
                  this.territoryBarCom.proBar.curProLvl = this.territoryLv;
                  if(this.isTerritorychange)
                  {
                     this.territoryBarCom.proBar.updateProgressByVal(this.territoryCurNum,this.territoryMaxNum,true);
                  }
                  else
                  {
                     this.territoryBarCom.proBar.updateProgressByVal(this.territoryCurNum,this.territoryMaxNum,false);
                  }
               }
               else
               {
                  this.sawluBarCom.visible = false;
                  this.sawluProValueLb.visible = false;
                  this.sawluNameSkinLb.visible = false;
                  this.territoryCurNum = data.hakiInfo.master.expe;
                  this.territoryMaxNum = int(this.territoryNumArr[0]);
                  this.territoryBarCom.proValueLb.text = this.territoryCurNum + "/" + this.territoryMaxNum;
                  this.territoryBarCom.proBar.proValueArr = this.territoryNumArr;
                  if(this.isTerritorychange)
                  {
                     this.territoryBarCom.proBar.updateProgressByVal(this.territoryCurNum,this.territoryMaxNum,true);
                  }
                  else
                  {
                     this.territoryBarCom.proBar.updateProgressByVal(this.territoryCurNum,this.territoryMaxNum,false);
                  }
               }
            }
            if(Boolean(data.hakiInfo) && data.hakiInfo.length != 0)
            {
               attLvl = int(data.hakiInfo.attack.level);
               this.attGLvl = attLvl;
               this.attNameSkinLb.text = Globalization.getString("ManlyModuleTxt.2") + " Lv " + this.attGLvl;
               if(attLvl >= 1)
               {
                  if(Boolean(this.attBarCom) && Boolean(this.attBarCom.parent))
                  {
                     this.attBarCom.parent.removeChild(this.attBarCom);
                  }
                  curSkinNum = int(this.attGLvl % 10);
                  skin = "ManlymGrade" + (curSkinNum + 1);
                  attStr = this.getProValue(data.hakiInfo.attack.property);
                  bgId = this.attGLvl - 1;
                  if(bgId == 0)
                  {
                     bgSkin = "ManlymGrade0";
                  }
                  else
                  {
                     bgSkin = "ManlymGrade0";
                  }
                  this.attBarCom = new ManlyPropertyBarComp(3,attStr,skin,bgSkin);
                  this.attBarCom.x = this.barX + 280;
                  this.attBarCom.y = this.barY + 20;
                  addChild(this.attBarCom);
                  if(attStr == "")
                  {
                     attStr = Globalization.getString("ManlyModuleTxt.6");
                  }
                  this.attProValueLb.text = attStr;
                  arrIdx = attLvl - 1;
                  this.attCurNum = data.hakiInfo.attack.expe;
                  this.attMaxNum = this.dominnerNumArr[arrIdx];
                  this.attBarCom.proValueLb.text = this.attCurNum + "/" + this.attMaxNum;
                  this.attBarCom.proBar.proValueArr = this.dominnerNumArr;
                  this.attBarCom.proBar.curProLvl = this.attGLvl;
                  if(this.isAttchange)
                  {
                     this.attBarCom.proBar.updateProgressByVal(this.attCurNum,this.attMaxNum,true);
                  }
                  else
                  {
                     this.attBarCom.proBar.updateProgressByVal(this.attCurNum,this.attMaxNum,false);
                  }
               }
               else
               {
                  this.attCurNum = data.hakiInfo.attack.expe;
                  this.attMaxNum = int(this.dominnerNumArr[0]);
                  this.attBarCom.proValueLb.text = this.attCurNum + "/" + this.attMaxNum;
                  this.attBarCom.proBar.proValueArr = this.dominnerNumArr;
                  if(this.isAttchange)
                  {
                     this.attBarCom.proBar.updateProgressByVal(this.attCurNum,this.attMaxNum,true);
                  }
                  else
                  {
                     this.attBarCom.proBar.updateProgressByVal(this.attCurNum,this.attMaxNum,false);
                  }
                  attStr1 = this.getProValue(data.hakiInfo.attack.property);
                  if(attStr1 == "")
                  {
                     this.attProValueLb.text = Globalization.getString("ManlyModuleTxt.6");
                  }
                  else
                  {
                     this.attProValueLb.text = attStr1;
                  }
               }
               defLvl = int(data.hakiInfo.defense.level);
               this.defGLvl = defLvl;
               this.defNameSkinLb.text = Globalization.getString("ManlyModuleTxt.3") + " Lv " + this.defGLvl;
               if(defLvl >= 1)
               {
                  if(Boolean(this.defenseBarCom) && Boolean(this.defenseBarCom.parent))
                  {
                     this.defenseBarCom.parent.removeChild(this.defenseBarCom);
                  }
                  curSkinNum = int(this.defGLvl % 10);
                  skindef = "ManlymGrade" + (curSkinNum + 1);
                  defStr = this.getProValue(data.hakiInfo.defense.property);
                  bgId = defLvl - 1;
                  if(bgId == 0)
                  {
                     bgSkin = "ManlymGrade0";
                  }
                  else
                  {
                     bgSkin = "ManlymGrade0";
                  }
                  this.defenseBarCom = new ManlyPropertyBarComp(1,defStr,skindef,bgSkin);
                  this.defenseBarCom.x = this.barX + 280;
                  this.defenseBarCom.y = this.barY + 80;
                  addChild(this.defenseBarCom);
                  if(defStr == "")
                  {
                     defStr = Globalization.getString("ManlyModuleTxt.7");
                  }
                  this.defProValueLb.text = defStr;
                  defIdx = defLvl - 1;
                  this.defCurNum = data.hakiInfo.defense.expe;
                  this.defMaxNum = this.dominnerNumArr[defIdx];
                  this.defenseBarCom.proBar.proValueArr = this.dominnerNumArr;
                  this.defenseBarCom.proBar.curProLvl = this.defGLvl;
                  if(this.isDefchange)
                  {
                     this.defenseBarCom.proBar.updateProgressByVal(this.defCurNum,this.defMaxNum,true);
                  }
                  else
                  {
                     this.defenseBarCom.proBar.updateProgressByVal(this.defCurNum,this.defMaxNum,false);
                  }
               }
               else
               {
                  this.defCurNum = data.hakiInfo.defense.expe;
                  this.defMaxNum = this.dominnerNumArr[0];
                  this.defenseBarCom.proBar.proValueArr = this.dominnerNumArr;
                  if(this.isDefchange)
                  {
                     this.defenseBarCom.proBar.updateProgressByVal(this.defCurNum,this.defMaxNum,true);
                  }
                  else
                  {
                     this.defenseBarCom.proBar.updateProgressByVal(this.defCurNum,this.defMaxNum,false);
                  }
                  defStr1 = this.getProValue(data.hakiInfo.defense.property);
                  if(defStr1 == "")
                  {
                     this.defProValueLb.text = Globalization.getString("ManlyModuleTxt.7");
                  }
                  else
                  {
                     this.defProValueLb.text = defStr1;
                  }
               }
               hpLvl = int(data.hakiInfo.hp.level);
               this.hpGLvl = hpLvl;
               this.bloodNameSkinLb.text = Globalization.getString("ManlyModuleTxt.4") + " Lv " + this.hpGLvl;
               if(hpLvl >= 1)
               {
                  if(Boolean(this.bloodBarCom) && Boolean(this.bloodBarCom.parent))
                  {
                     this.bloodBarCom.parent.removeChild(this.bloodBarCom);
                  }
                  curSkinNum = int(this.hpGLvl % 10);
                  skinhp = "ManlymGrade" + (curSkinNum + 1);
                  hpStr = this.getProValue(data.hakiInfo.hp.property);
                  bgId = hpLvl - 1;
                  if(bgId == 0)
                  {
                     bgSkin = "ManlymGrade0";
                  }
                  else
                  {
                     bgSkin = "ManlymGrade0";
                  }
                  this.bloodBarCom = new ManlyPropertyBarComp(2,hpStr,skinhp,bgSkin);
                  this.bloodBarCom.x = this.barX + 280;
                  this.bloodBarCom.y = this.barY + 140;
                  addChild(this.bloodBarCom);
                  if(hpStr == "")
                  {
                     hpStr = Globalization.getString("ManlyModuleTxt.5");
                  }
                  this.hpProValueLb.text = hpStr;
                  setChildIndex(DisplayObject(this.buttonSp),this.numChildren - 1);
                  hpIdx = hpLvl - 1;
                  this.bloodCurNum = data.hakiInfo.hp.expe;
                  this.bloodMaxNum = this.dominnerNumArr[hpIdx];
                  this.bloodBarCom.proBar.proValueArr = this.dominnerNumArr;
                  this.bloodBarCom.proBar.curProLvl = this.hpGLvl;
                  if(this.isHpchange)
                  {
                     this.bloodBarCom.proBar.updateProgressByVal(this.bloodCurNum,this.bloodMaxNum,true);
                  }
                  else
                  {
                     this.bloodBarCom.proBar.updateProgressByVal(this.bloodCurNum,this.bloodMaxNum,false);
                  }
               }
               else
               {
                  this.bloodCurNum = data.hakiInfo.hp.expe;
                  this.bloodMaxNum = this.dominnerNumArr[0];
                  this.bloodBarCom.proBar.proValueArr = this.dominnerNumArr;
                  if(this.isHpchange)
                  {
                     this.bloodBarCom.proBar.updateProgressByVal(this.bloodCurNum,this.bloodMaxNum,true);
                  }
                  else
                  {
                     this.bloodBarCom.proBar.updateProgressByVal(this.bloodCurNum,this.bloodMaxNum,false);
                  }
                  hpStr1 = this.getProValue(data.hakiInfo.hp.property);
                  if(hpStr1 == "")
                  {
                     this.hpProValueLb.text = Globalization.getString("ManlyModuleTxt.5");
                  }
                  else
                  {
                     this.hpProValueLb.text = hpStr1;
                  }
               }
               sawluLvl = int(data.hakiInfo.xiuluo.level);
               this.sawluGLvl = sawluLvl;
               this.sawluNameSkinLb.text = GL.MANLYSAWLUTXT + " Lv " + this.sawluGLvl;
               if(this.sawluGLvl >= 1)
               {
                  if(Boolean(this.sawluBarCom) && Boolean(this.sawluBarCom.parent))
                  {
                     this.sawluBarCom.parent.removeChild(this.sawluBarCom);
                  }
                  curSkinNum = int(this.sawluGLvl % 10);
                  skinsawlu = "ManlymGrade" + (curSkinNum + 1);
                  sawluStr = this.getProValue(data.hakiInfo.xiuluo.property);
                  bgId = sawluLvl - 1;
                  if(bgId == 0)
                  {
                     bgSkin = "ManlymGrade0";
                  }
                  else
                  {
                     bgSkin = "ManlymGrade0";
                  }
                  this.sawluBarCom = new ManlyPropertyBarComp(4,sawluStr,skinsawlu,bgSkin);
                  this.sawluBarCom.x = this.barX + 280;
                  this.sawluBarCom.y = this.barY - 52;
                  addChild(this.sawluBarCom);
                  if(sawluStr == "")
                  {
                     sawluStr = GL.MANLYSAWLUTXT;
                  }
                  this.sawluProValueLb.text = sawluStr;
                  setChildIndex(DisplayObject(this.buttonSp),this.numChildren - 1);
                  sawluIdx = sawluLvl - 1;
                  this.sawluCurNum = data.hakiInfo.xiuluo.expe;
                  this.sawluMaxNum = this.sawluNumArr[sawluIdx];
                  this.sawluBarCom.proBar.proValueArr = this.sawluNumArr;
                  this.sawluBarCom.proBar.curProLvl = this.sawluGLvl;
                  if(this.isSawluchange)
                  {
                     this.sawluBarCom.proBar.updateProgressByVal(this.sawluCurNum,this.sawluMaxNum,true);
                  }
                  else
                  {
                     this.sawluBarCom.proBar.updateProgressByVal(this.sawluCurNum,this.sawluMaxNum,false);
                  }
               }
               else
               {
                  this.sawluCurNum = data.hakiInfo.xiuluo.expe;
                  this.sawluMaxNum = this.sawluNumArr[0];
                  this.sawluBarCom.proBar.proValueArr = this.sawluNumArr;
                  if(this.isSawluchange)
                  {
                     this.sawluBarCom.proBar.updateProgressByVal(this.sawluCurNum,this.sawluMaxNum,true);
                  }
                  else
                  {
                     this.sawluBarCom.proBar.updateProgressByVal(this.sawluCurNum,this.sawluMaxNum,false);
                  }
                  sawluStr1 = this.getProValue(data.hakiInfo.xiuluo.property);
                  if(sawluStr1 == "")
                  {
                     this.sawluProValueLb.text = Globalization.getString("manlySawlu.3");
                  }
                  else
                  {
                     this.sawluProValueLb.text = sawluStr1;
                  }
               }
               if(MainData.getInstance().manlyData.manlyLv == 0 || this.roleStand)
               {
                  this.sawluBarCom.visible = false;
                  this.sawluProValueLb.visible = false;
                  this.sawluNameSkinLb.visible = false;
                  this.manlyG(this.attGLvl,this.defGLvl,this.hpGLvl);
                  manlyNum = int((this.attCurNum + this.defCurNum + this.bloodCurNum) * this.configNum * 0.0001);
               }
               else if(!this.roleStand)
               {
                  this.sawluBarCom.visible = true;
                  this.sawluProValueLb.visible = true;
                  this.sawluNameSkinLb.visible = true;
                  if(Boolean(MainData.getInstance().manlyData.judeAfterOneManlyHero(this.curHeroHtid)) || Boolean(MainData.getInstance().manlyData.judeAfterTwoManlyHero(this.curHeroHtid)))
                  {
                     this.manlyG(this.attGLvl,this.defGLvl,this.hpGLvl,this.sawluGLvl);
                  }
                  else
                  {
                     this.manlyG(this.attGLvl,this.defGLvl,this.hpGLvl);
                  }
                  manlyNum = int((this.attCurNum + this.defCurNum + this.bloodCurNum + this.sawluCurNum) * this.configNum * 0.0001);
               }
               this.manlyNumLb.text = String(manlyNum);
            }
            else
            {
               this.mGradeNum = 0;
               this.manlyG(0,0,0);
               this.attCurNum = 0;
               this.defCurNum = 0;
               this.bloodCurNum = 0;
               this.sawluCurNum = 0;
               this.attGLvl = 0;
               this.defGLvl = 0;
               this.hpGLvl = 0;
               this.sawluGLvl = 0;
               this.bloodMaxNum = this.defMaxNum = this.attMaxNum = this.dominnerNumArr[0];
               this.attBarCom.proValueLb.text = this.attCurNum + "/" + this.attMaxNum;
               this.attBarCom.proBar.proValueArr = this.dominnerNumArr;
               this.attBarCom.proBar.updateProgressByVal(this.attCurNum,this.attMaxNum);
               this.defenseBarCom.proValueLb.text = this.defCurNum + "/" + this.defMaxNum;
               this.defenseBarCom.proBar.proValueArr = this.dominnerNumArr;
               this.defenseBarCom.proBar.updateProgressByVal(this.defCurNum,this.defMaxNum);
               this.bloodBarCom.proValueLb.text = this.bloodCurNum + "/" + this.bloodMaxNum;
               this.bloodBarCom.proBar.proValueArr = this.dominnerNumArr;
               this.bloodBarCom.proBar.updateProgressByVal(this.bloodCurNum,this.bloodMaxNum);
               this.manlyNumLb.text = "0";
               this.attNameSkinLb.text = Globalization.getString("ManlyModuleTxt.2") + " Lv " + 0;
               this.defNameSkinLb.text = Globalization.getString("ManlyModuleTxt.3") + " Lv " + 0;
               this.bloodNameSkinLb.text = Globalization.getString("ManlyModuleTxt.4") + " Lv " + 0;
               this.attProValueLb.text = Globalization.getString("ManlyModuleTxt.6");
               this.defProValueLb.text = Globalization.getString("ManlyModuleTxt.7");
               this.hpProValueLb.text = Globalization.getString("ManlyModuleTxt.5");
               this.sawluBarCom.visible = false;
               this.sawluProValueLb.visible = false;
            }
         }
         if(htid == MainData.getInstance().groupData.roleModle.htid)
         {
            imageDress = MainData.getInstance().userData.imageDress;
            if(Boolean(imageDress) && imageDress.length > 0)
            {
               tempId = imageDress[0].template_id;
               dressMaterialName = HeroImageDressADT.getImageDressMaterial(int(tempId),htid);
               if(dressMaterialName == "")
               {
                  this.standHeroModel.refresh(htid);
               }
               else
               {
                  this.standHeroModel.refreshWithSWFName(dressMaterialName,htid);
               }
            }
            else
            {
               this.standHeroModel.refresh(htid);
            }
         }
         else
         {
            atk = int(MainData.getInstance().manlyData.strengthHeroWinStandOrAttack(htid));
            if(atk == 0)
            {
               this.standHeroModel.refresh(htid);
            }
            else if(atk == 1)
            {
               this.standHeroModel.refresh(htid,true);
            }
            else if(atk == 2)
            {
               this.standHeroModel.refresh(htid,false,true);
            }
         }
      }
      
      private function manlyG(param1:int, param2:int, param3:int, param4:int = 0) : void
      {
         var _loc11_:int = 0;
         var _loc12_:int = 0;
         var _loc13_:int = 0;
         var _loc5_:Array = [];
         _loc5_.push(param1);
         _loc5_.push(param2);
         _loc5_.push(param3);
         if(MainData.getInstance().manlyData.manlyLv != 0 && (Boolean(MainData.getInstance().manlyData.judeAfterOneManlyHero(this.curHeroHtid)) || Boolean(MainData.getInstance().manlyData.judeAfterTwoManlyHero(this.curHeroHtid))))
         {
            _loc5_.push(param4);
         }
         _loc5_.sort(Array.NUMERIC);
         this.mGradeNum = int(_loc5_[0]);
         this.initBallAndNum(this.mGradeNum);
         var _loc6_:int = this.mGradeNum / 10;
         var _loc7_:int = this.mGradeNum % 10;
         if(Boolean(this.mLvlSkin1) && Boolean(this.mLvlSkin1.parent))
         {
            this.mLvlSkin1.parent.removeChild(this.mLvlSkin1);
            this.mLvlSkin1 = null;
         }
         if(Boolean(this.mLvlSkin2) && Boolean(this.mLvlSkin2.parent))
         {
            this.mLvlSkin2.parent.removeChild(this.mLvlSkin2);
            this.mLvlSkin2 = null;
         }
         if(_loc6_ == 0)
         {
            this.xiuluoGradeSkin.x = this.mLvlSkin.x - 150 + 20;
         }
         else
         {
            this.mLvlSkin1 = UIManager.getUISkin("ManlyNum" + _loc6_);
            this.mLvlSkin1.x = this.mLvlSkin.x - 50;
            this.mLvlSkin1.y = this.mLvlSkin.y + 5;
            addChild(this.mLvlSkin1);
            this.xiuluoGradeSkin.x = this.mLvlSkin.x - 150;
         }
         this.mLvlSkin2 = UIManager.getUISkin("ManlyNum" + _loc7_);
         this.mLvlSkin2.x = this.mLvlSkin.x - 25;
         this.mLvlSkin2.y = this.mLvlSkin.y + 5;
         addChild(this.mLvlSkin2);
         var _loc8_:Boolean = false;
         if(this.mGradeNum == this.dominnerNumArr.length - 1)
         {
            _loc11_ = int(this.dominnerNumArr[this.dominnerNumArr.length - 1]);
            if(this.attCurNum == _loc11_ && this.defCurNum == _loc11_ && this.bloodCurNum == _loc11_)
            {
               _loc8_ = true;
               this.attNameSkinLb.text = Globalization.getString("ManlyModuleTxt.2") + " Lv " + this.dominnerNumArr.length;
               this.defNameSkinLb.text = Globalization.getString("ManlyModuleTxt.3") + " Lv " + this.dominnerNumArr.length;
               this.bloodNameSkinLb.text = Globalization.getString("ManlyModuleTxt.4") + " Lv " + this.dominnerNumArr.length;
               if(MainData.getInstance().manlyData.manlyLv != 0)
               {
                  if(this.sawluCurNum == _loc11_)
                  {
                     this.sawluNameSkinLb.text = GL.MANLYSAWLUTXT + " Lv " + this.dominnerNumArr.length;
                  }
                  else
                  {
                     _loc8_ = false;
                  }
               }
               if(Boolean(this.mLvlSkin1) && Boolean(this.mLvlSkin1.parent))
               {
                  this.mLvlSkin1.parent.removeChild(this.mLvlSkin1);
                  this.mLvlSkin1 = null;
               }
               if(Boolean(this.mLvlSkin2) && Boolean(this.mLvlSkin2.parent))
               {
                  this.mLvlSkin2.parent.removeChild(this.mLvlSkin2);
                  this.mLvlSkin2 = null;
               }
               _loc12_ = int(this.dominnerNumArr.length) / 10;
               _loc13_ = int(this.dominnerNumArr.length) % 10;
               this.mLvlSkin1 = UIManager.getUISkin("ManlyNum" + _loc12_);
               addChild(this.mLvlSkin1);
               this.mLvlSkin1.x = this.mGNumTxtX - 50;
               this.mLvlSkin1.y = this.mLvlSkin.y;
               this.mLvlSkin2 = UIManager.getUISkin("ManlyNum" + _loc13_);
               addChild(this.mLvlSkin2);
               this.mLvlSkin2.x = this.mGNumTxtX - 25;
               this.mLvlSkin2.y = this.mLvlSkin.y;
            }
         }
         var _loc9_:int = this.mGradeNum + 1;
         if(_loc8_)
         {
            this.initBall(_loc6_,_loc7_,_loc9_);
         }
         else
         {
            this.initBall(_loc6_,_loc7_,this.mGradeNum);
         }
         if(this.roleStand)
         {
            this.roleHeroManlyBtnVis(this.mGradeNum);
         }
         if(_loc9_ >= int(this.dominnerNumArr.length))
         {
            this.labelTell.visible = false;
            return;
         }
         this.labelTell.visible = true;
         var _loc10_:int = int(this.dominnerNumArr[this.mGradeNum]);
         this.labelTell.text = StringUtil.substitute(Globalization.getString("ManlyModuleTxt.1"),_loc10_,_loc9_);
         if(this.roleStand)
         {
            this.roleHeroManlyBtnVis(this.mGradeNum);
         }
         else
         {
            this.manlyBtnVisibel(this.mGradeNum);
         }
      }
      
      private function roleHeroManlyBtnVis(param1:int) : void
      {
         var configManlyLvl:int = 0;
         var curT:int = param1;
         var terrorLv:int = int(MainData.getInstance().groupData.roleModle.territoryLv);
         var curLv:int = terrorLv + 1;
         if(curLv > XmlManager.domineerLeaderXml.children().length())
         {
            curLv = int(XmlManager.domineerLeaderXml.children().length());
            this.manlyHeroBtn.visible = false;
         }
         else
         {
            configManlyLvl = int(XmlManager.domineerLeaderXml.children().(@id == curLv).attribute("needDomineerlevel"));
            if(curT >= configManlyLvl)
            {
               this.manlyHeroBtn.visible = true;
            }
            else
            {
               this.manlyHeroBtn.visible = false;
            }
         }
      }
      
      private function manlyBtnVisibel(param1:int) : void
      {
         var configManlyLvl:int = 0;
         var curModelId:int = 0;
         var curNum:int = param1;
         if(MainData.getInstance().manlyData.judeTwoManlyHero(this.curHeroHtid))
         {
            if(this.manlyBtnVis)
            {
               return;
            }
            configManlyLvl = int(XmlManager.manlyHeroXML.children().(@needHeroTid == curHeroHtid).attribute("needDomineerlevel"));
            if(curNum >= configManlyLvl)
            {
               this.manlyHeroBtn.text = Globalization.getString("ManlyModuleTxt.33");
               this.manlyHeroBtn.visible = true;
            }
            else
            {
               this.manlyHeroBtn.visible = false;
            }
         }
         else
         {
            if(this.manlyBtnVis)
            {
               return;
            }
            curModelId = int(HeroDataUtil.indexHeroModelID(this.curHeroHtid));
            configManlyLvl = int(XmlManager.manlyHeroXML.children().(@needHeroTid == curHeroHtid).attribute("needDomineerlevel"));
            if(curNum >= configManlyLvl)
            {
               this.manlyHeroBtn.text = Globalization.getString("ManlyModuleTxt.13");
               this.manlyHeroBtn.visible = true;
            }
            else
            {
               this.manlyHeroBtn.visible = false;
            }
         }
      }
      
      private function deleteBall() : void
      {
         while(this.ballSp.numChildren)
         {
            this.ballSp.removeChildAt(0);
         }
      }
      
      private function resetBallAndNum() : void
      {
      }
      
      private function initBallAndNum(param1:int) : void
      {
      }
      
      public function layout() : void
      {
      }
   }
}

