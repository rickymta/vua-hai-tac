package manlymodule.mvc.view.components
{
   import flash.display.MovieClip;
   import game.data.MainData;
   import game.data.dressRoom.HeroImageDressADT;
   import game.data.group.HeroDetailData;
   import game.data.group.HeroDetailDataForWatch;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.equipList.HeroStandAnimationWithToolTip;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class AdvancedLayerComp extends PopUpWindow
   {
      
      public static const NAME:String = "manlymodule.mvc.view.components.AdvancedLayerComp";
      
      private var _sceneBTN:SceneBTNComp;
      
      private var manlyHeroList:MyManlyHeroComp;
      
      private var standHeroModel:HeroStandAnimationWithToolTip;
      
      private var afterHeroModel:HeroStandAnimationWithToolTip;
      
      private var standHeroInfoMC:StandHeroProInfo;
      
      private var afterHeroInfoMC:StandHeroProInfo;
      
      private var infoMC:StandHeroProInfo;
      
      private var manlyArrow:UISkin;
      
      private var manlyArrTit:UISkin;
      
      public var manlyAdvBtn:Button;
      
      public var advHtid:int;
      
      public var hakiGrade:int;
      
      private var hakiAttLvl:int;
      
      private var hakiDefLvl:int;
      
      private var hakiHpLvl:int;
      
      private var needGradeLb:Label;
      
      private var nowGradeLb:Label;
      
      public var needHeroLvlLb:Label;
      
      public var needHeroLvl:int;
      
      public var heroModelId:int;
      
      private var nowTerrorLvSkin:UISkin;
      
      private var afterTerrorLvSkin:UISkin;
      
      private var nowTerEffect:MovieClip;
      
      private var nowTerEffectBottom:MovieClip;
      
      private var afterTerEffect:MovieClip;
      
      private var afterTerEffectBottom:MovieClip;
      
      public function AdvancedLayerComp()
      {
         super(600,495);
         this.initUI();
         this.isLive = true;
      }
      
      private function initUI() : void
      {
         var _loc1_:UISkin = null;
         _loc1_ = UIManager.getUISkin("manlyAdvBg1");
         _loc1_.x = -2;
         _loc1_.y = 20;
         addChild(_loc1_);
         this.manlyHeroList = new MyManlyHeroComp();
         var _loc2_:Array = this.initdominner();
         this.manlyHeroList.isAdvance = true;
         this.manlyHeroList.setData(_loc2_);
         this.manlyHeroList.x = 40;
         this.manlyHeroList.y = 65;
         this.manlyArrow = UIManager.getUISkin("manlyArrow");
         this.manlyArrow.x = 280;
         this.manlyArrow.y = 140;
         addChild(this.manlyArrow);
         this.manlyArrTit = UIManager.getUISkin("manlyArrowSmall");
         this.manlyArrTit.x = this.manlyArrow.x + 5;
         this.manlyArrTit.y = 270;
         addChild(this.manlyArrTit);
         this.manlyArrTit = UIManager.getUISkin("manlyArrowSmall");
         this.manlyArrTit.x = this.manlyArrow.x + 5;
         this.manlyArrTit.y = 335;
         addChild(this.manlyArrTit);
         this.manlyArrTit = UIManager.getUISkin("manlyArrowSmall");
         this.manlyArrTit.x = this.manlyArrow.x + 5;
         this.manlyArrTit.y = 395;
         addChild(this.manlyArrTit);
         this.manlyAdvBtn = new Button(Globalization.getString("ManlyModuleTxt.20"),null,80,UIManager.getMultiUISkin("button_big"));
         this.manlyAdvBtn.x = 260;
         this.manlyAdvBtn.y = 450;
         addChild(this.manlyAdvBtn);
         this.standHeroModel = new HeroStandAnimationWithToolTip();
         this.standHeroModel.x = 100;
         this.standHeroModel.y = 30;
         addChild(this.standHeroModel);
         this.afterHeroModel = new HeroStandAnimationWithToolTip();
         this.afterHeroModel.x = 350;
         this.afterHeroModel.y = 30;
         addChild(this.afterHeroModel);
         this.standHeroInfoMC = new StandHeroProInfo();
         this.standHeroInfoMC.x = -100;
         this.standHeroInfoMC.y = 245;
         addChild(this.standHeroInfoMC);
         this.afterHeroInfoMC = new StandHeroProInfo(false);
         this.afterHeroInfoMC.x = 210;
         this.afterHeroInfoMC.y = 245;
         addChild(this.afterHeroInfoMC);
         this.needGradeLb = new Label("",TextFormatLib.format_0xFFF600_12px);
         this.needGradeLb.x = 400;
         this.needGradeLb.y = 450;
         addChild(this.needGradeLb);
         this.nowGradeLb = new Label("",TextFormatLib.format_0xFFF600_12px);
         this.nowGradeLb.x = this.needGradeLb.x;
         this.nowGradeLb.y = this.needGradeLb.y + 20;
         addChild(this.nowGradeLb);
         this.nowGradeLb.visible = false;
         this.needHeroLvlLb = new Label("",TextFormatLib.format_0xFFF600_12px);
         this.needHeroLvlLb.x = this.needGradeLb.x;
         this.needHeroLvlLb.y = this.needGradeLb.y + 17;
         addChild(this.needHeroLvlLb);
         this.layout();
      }
      
      private function fashionModelRefresh(param1:HeroStandAnimationWithToolTip, param2:int) : void
      {
         var _loc4_:String = null;
         var _loc5_:String = null;
         var _loc3_:Array = MainData.getInstance().userData.imageDress;
         if(Boolean(_loc3_) && _loc3_.length > 0)
         {
            _loc4_ = _loc3_[0].template_id;
            _loc5_ = HeroImageDressADT.getImageDressMaterial(int(_loc4_),this.heroModelId);
            if(_loc5_ == "")
            {
               param1.refresh(this.heroModelId);
            }
            else
            {
               param1.refreshWithSWFName(_loc5_,this.heroModelId);
            }
         }
         else
         {
            param1.refresh(this.heroModelId);
         }
      }
      
      private function addHeroManlyEffectMC() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         if(Boolean(this.standHeroModel) && Boolean(this.standHeroModel.parent))
         {
            this.standHeroModel.parent.removeChild(this.standHeroModel);
         }
         if(Boolean(this.afterHeroModel) && Boolean(this.afterHeroModel.parent))
         {
            this.afterHeroModel.parent.removeChild(this.afterHeroModel);
         }
         if(Boolean(this.nowTerEffect) && Boolean(this.nowTerEffect.parent))
         {
            this.nowTerEffect.parent.removeChild(this.nowTerEffect);
         }
         if(Boolean(this.afterTerEffect) && Boolean(this.afterTerEffect.parent))
         {
            this.afterTerEffect.parent.removeChild(this.afterTerEffect);
         }
         if(Boolean(this.nowTerEffectBottom) && Boolean(this.nowTerEffectBottom.parent))
         {
            this.nowTerEffectBottom.parent.removeChild(this.nowTerEffectBottom);
         }
         if(Boolean(this.afterTerEffectBottom) && Boolean(this.afterTerEffectBottom.parent))
         {
            this.afterTerEffectBottom.parent.removeChild(this.afterTerEffectBottom);
         }
         this.standHeroModel = new HeroStandAnimationWithToolTip();
         this.standHeroModel.x = 100;
         this.standHeroModel.y = 30;
         this.afterHeroModel = new HeroStandAnimationWithToolTip();
         this.afterHeroModel.x = 350;
         this.afterHeroModel.y = 30;
         if(MainData.getInstance().groupData.roleModle.htid == this.heroModelId)
         {
            _loc1_ = int(MainData.getInstance().groupData.roleModle.territoryLv);
            _loc2_ = _loc1_ + 1;
            if(_loc2_ > XmlManager.domineerLeaderXml.children().length())
            {
               _loc2_ = int(XmlManager.domineerLeaderXml.children().length());
            }
            if(_loc1_ != 0)
            {
               this.nowTerEffect = new MovieClip();
               this.nowTerEffect = AssetManager.getMc("roleManlyEffect" + _loc1_);
               this.nowTerEffect.x = this.standHeroModel.x + 60;
               this.nowTerEffect.y = this.standHeroModel.y + 200;
               this.nowTerEffect.mouseEnabled = false;
               this.nowTerEffectBottom = new MovieClip();
               this.nowTerEffectBottom = AssetManager.getMc("roleManlyEffect" + _loc1_ + "_bottom");
               this.nowTerEffectBottom.x = this.standHeroModel.x + 60;
               this.nowTerEffectBottom.y = this.standHeroModel.y + 200;
               this.nowTerEffectBottom.mouseEnabled = false;
            }
            this.afterTerEffect = new MovieClip();
            this.afterTerEffect = AssetManager.getMc("roleManlyEffect" + _loc2_);
            this.afterTerEffect.x = this.afterHeroModel.x + 60;
            this.afterTerEffect.y = this.afterHeroModel.y + 200;
            this.afterTerEffect.mouseEnabled = false;
            this.afterTerEffectBottom = new MovieClip();
            this.afterTerEffectBottom = AssetManager.getMc("roleManlyEffect" + _loc2_ + "_bottom");
            this.afterTerEffectBottom.x = this.afterHeroModel.x + 60;
            this.afterTerEffectBottom.y = this.afterHeroModel.y + 200;
            this.afterTerEffectBottom.mouseEnabled = false;
            if(_loc1_ != 0)
            {
               addChild(this.nowTerEffectBottom);
            }
            addChild(this.afterTerEffectBottom);
            addChild(this.standHeroModel);
            addChild(this.afterHeroModel);
            addChild(this.afterTerEffect);
            if(_loc1_ != 0)
            {
               addChild(this.nowTerEffect);
            }
         }
         else
         {
            addChild(this.standHeroModel);
            addChild(this.afterHeroModel);
         }
      }
      
      public function initModel() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         if(this.heroModelId == 0)
         {
            this.heroModelId = this.manlyHeroList.firstModeId;
         }
         this.addHeroManlyEffectMC();
         this.fashionModelRefresh(this.standHeroModel,this.heroModelId);
         this.fashionModelRefresh(this.afterHeroModel,this.heroModelId);
         this.resetHeroProAndModelInfo(this.heroModelId);
         if(Boolean(this.nowTerrorLvSkin) && Boolean(this.nowTerrorLvSkin.parent))
         {
            this.nowTerrorLvSkin.parent.removeChild(this.nowTerrorLvSkin);
         }
         if(Boolean(this.afterTerrorLvSkin) && Boolean(this.afterTerrorLvSkin.parent))
         {
            this.afterTerrorLvSkin.parent.removeChild(this.afterTerrorLvSkin);
         }
         if(MainData.getInstance().groupData.roleModle.htid == this.heroModelId)
         {
            this.needGradeLb.x = 400;
            this.needHeroLvlLb.x = this.needGradeLb.x;
            _loc1_ = int(MainData.getInstance().groupData.roleModle.territoryLv);
            if(_loc1_ != 0)
            {
               this.nowTerrorLvSkin = UIManager.getUISkin("ManlyTerrortory" + _loc1_);
               this.nowTerrorLvSkin.x = this.standHeroModel.x + 10;
               this.nowTerrorLvSkin.y = this.standHeroModel.y;
               addChild(this.nowTerrorLvSkin);
            }
            _loc2_ = _loc1_ + 1;
            if(_loc2_ > XmlManager.domineerLeaderXml.children().length())
            {
               _loc2_ = int(XmlManager.domineerLeaderXml.children().length());
            }
            if(_loc2_ != 0)
            {
               this.afterTerrorLvSkin = UIManager.getUISkin("ManlyTerrortory" + _loc2_);
               this.afterTerrorLvSkin.x = this.afterHeroModel.x + 10;
               this.afterTerrorLvSkin.y = this.afterHeroModel.y;
               addChild(this.afterTerrorLvSkin);
            }
            if(this.needHeroLvl != 0)
            {
               this.needHeroLvlLb.text = StringUtil.substitute(Globalization.getString("manlyRoleHero.8"),this.needHeroLvl);
            }
            else
            {
               this.needHeroLvlLb.text = StringUtil.substitute(Globalization.getString("manlyRoleHero.9"),this.needHeroLvl);
            }
         }
         else
         {
            this.needGradeLb.x = 400;
            this.needHeroLvlLb.x = this.needGradeLb.x;
            if(this.needHeroLvl != 0)
            {
               this.needHeroLvlLb.text = StringUtil.substitute(Globalization.getString("manlyHeroNeedLv.1"),this.needHeroLvl);
            }
            else
            {
               this.needHeroLvlLb.text = StringUtil.substitute(Globalization.getString("manlyHeroNeedLv.2"),this.needHeroLvl);
            }
         }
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
      
      public function layout() : void
      {
      }
      
      public function hasHeroEnable(param1:int) : Boolean
      {
         if(MainData.getInstance().groupData.hasHeroByHtid(param1))
         {
            return true;
         }
         return false;
      }
      
      public function resetHeroProAndModelInfo(param1:int) : void
      {
         var afterHtid:int = 0;
         var needGrade:int = 0;
         var needBirthHero:HeroDetailDataForWatch = null;
         var afterHeroData:HeroDetailDataForWatch = null;
         var curLv:int = 0;
         var curGrade:int = 0;
         var htid:int = param1;
         this.advHtid = htid;
         afterHtid = int(XmlManager.manlyHeroXML.children().(@needHeroTid == htid).attribute("afterTransferTid"));
         needGrade = int(XmlManager.manlyHeroXML.children().(@needHeroTid == htid).attribute("needDomineerlevel"));
         if(MainData.getInstance().groupData.roleModle.htid == htid)
         {
            this.fashionModelRefresh(this.standHeroModel,htid);
            this.fashionModelRefresh(this.afterHeroModel,htid);
         }
         else
         {
            this.standHeroModel.refresh(htid);
            this.afterHeroModel.refresh(afterHtid);
         }
         needBirthHero = new HeroDetailDataForWatch({
            "hid":htid,
            "htid":htid,
            "rebirthNum":0
         });
         if(MainData.getInstance().groupData.roleModle.htid != htid)
         {
            afterHeroData = new HeroDetailDataForWatch({
               "hid":afterHtid,
               "htid":afterHtid,
               "rebirthNum":0
            });
         }
         if(MainData.getInstance().groupData.roleModle.htid == htid)
         {
            this.standHeroInfoMC.setInfo(needBirthHero,0,htid);
            this.afterHeroInfoMC.setInfo(needBirthHero,0,htid,true);
         }
         else
         {
            this.standHeroInfoMC.setInfo(needBirthHero,0);
            this.afterHeroInfoMC.setInfo(afterHeroData,0);
         }
         this.getHakiGrade(htid);
         if(MainData.getInstance().groupData.roleModle.htid == htid)
         {
            curLv = MainData.getInstance().groupData.roleModle.territoryLv + 1;
            if(curLv > XmlManager.domineerLeaderXml.children().length())
            {
               this.needGradeLb.text = Globalization.getString("manlyRoleHero.2");
               return;
            }
            curGrade = int(XmlManager.domineerLeaderXml.children().(@id == curLv).attribute("needDomineerlevel"));
            this.needGradeLb.text = StringUtil.substitute(Globalization.getString("manlyRoleHero.6"),curGrade);
         }
         else
         {
            this.needGradeLb.text = StringUtil.substitute(Globalization.getString("ManlyModuleTxt.10"),needGrade);
         }
      }
      
      public function heroData(param1:int) : HeroDetailData
      {
         var _loc2_:HeroDetailData = null;
         return new HeroDetailData({"htid":param1});
      }
      
      private function getHakiGrade(param1:int) : void
      {
         var _loc2_:HeroDetailData = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         if(MainData.getInstance().tavernData.hasHero(param1))
         {
            _loc2_ = MainData.getInstance().tavernData.getHeroInfo(param1);
         }
         else if(MainData.getInstance().groupData.hasHeroByHtid(param1))
         {
            _loc2_ = MainData.getInstance().groupData.indexHeroByHtid(param1);
         }
         if(_loc2_ != null)
         {
            if(Boolean(_loc2_.hakiInfo) && _loc2_.hakiInfo.length != 0)
            {
               _loc3_ = int(_loc2_.hakiInfo.attack.level);
               this.hakiAttLvl = _loc3_;
               _loc4_ = int(_loc2_.hakiInfo.defense.level);
               this.hakiDefLvl = _loc4_;
               _loc5_ = int(_loc2_.hakiInfo.hp.level);
               this.hakiHpLvl = _loc5_;
               this.st(this.hakiAttLvl,this.hakiDefLvl,this.hakiHpLvl);
            }
            else
            {
               this.hakiGrade = 0;
            }
         }
         if(param1 == MainData.getInstance().groupData.roleModle.htid)
         {
            this.fashionModelRefresh(this.standHeroModel,param1);
         }
         else
         {
            this.standHeroModel.refresh(param1);
         }
      }
      
      private function st(param1:int, param2:int, param3:int) : void
      {
         var _loc4_:Array = [];
         _loc4_.push(param1);
         _loc4_.push(param2);
         _loc4_.push(param3);
         _loc4_.sort(Array.NUMERIC);
         this.hakiGrade = int(_loc4_[0]);
      }
   }
}

