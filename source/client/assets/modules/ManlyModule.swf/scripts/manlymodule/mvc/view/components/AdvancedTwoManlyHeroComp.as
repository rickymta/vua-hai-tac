package manlymodule.mvc.view.components
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.dressRoom.HeroImageDressADT;
   import game.data.group.HeroDetailData;
   import game.data.group.HeroDetailDataForWatch;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.equipList.HeroStandAnimationWithToolTip;
   import game.modules.user.view.HeroNatureSkillData;
   import game.modules.user.view.HeroNatureSkillSlot;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class AdvancedTwoManlyHeroComp extends PopUpWindow
   {
      
      public static const NAME:String = "manlymodule.mvc.view.components.AdvancedTwoManlyHeroComp";
      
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
      
      private var hakiXiuluoLvl:int;
      
      private var needGradeLb:Label;
      
      private var nowGradeLb:Label;
      
      public var needHeroLvlLb:Label;
      
      public var needHeroLvl:int;
      
      public var heroModelId:int;
      
      private var afterModelId:int;
      
      private var nowTerrorLvSkin:UISkin;
      
      private var afterTerrorLvSkin:UISkin;
      
      private var nowTerEffect:MovieClip;
      
      private var nowTerEffectBottom:MovieClip;
      
      private var afterTerEffect:MovieClip;
      
      private var afterTerEffectBottom:MovieClip;
      
      private var closeHeroShowBtn:ImgButton;
      
      private var curHeroNatureData:HeroNatureSkillData;
      
      public var natureSkillIcon:HeroNatureSkillSlot;
      
      public function AdvancedTwoManlyHeroComp()
      {
         super(600,495,null,false);
         this.initUI();
         this.isLive = true;
      }
      
      private function initUI() : void
      {
         var _loc1_:UISkin = null;
         _loc1_ = UIManager.getUISkin("manlyTwoAdvBg3");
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
         this.manlyAdvBtn = new Button(Globalization.getString("ManlyModuleTxt.33"),null,80,UIManager.getMultiUISkin("button_big"));
         this.manlyAdvBtn.x = 260;
         this.manlyAdvBtn.y = 450;
         addChild(this.manlyAdvBtn);
         this.standHeroModel = new HeroStandAnimationWithToolTip();
         this.standHeroModel.x = 100;
         this.standHeroModel.y = 30;
         this.afterHeroModel = new HeroStandAnimationWithToolTip();
         this.afterHeroModel.x = 350;
         this.afterHeroModel.y = 30;
         this.natureSkillIcon = new HeroNatureSkillSlot();
         this.natureSkillIcon.x = 510;
         this.natureSkillIcon.y = 75;
         this.standHeroInfoMC = new StandHeroProInfo();
         this.standHeroInfoMC.x = -100;
         this.standHeroInfoMC.y = 245;
         this.afterHeroInfoMC = new StandHeroProInfo(false);
         this.afterHeroInfoMC.x = 210;
         this.afterHeroInfoMC.y = 245;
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
         this.closeHeroShowBtn = new ImgButton(UIManager.getMultiUISkin("btn_close2"));
         this.closeHeroShowBtn.x = 545;
         this.closeHeroShowBtn.y = 0;
         this.closeHeroShowBtn.addEventListener(MouseEvent.CLICK,this.closeHeroHandler);
         this.layout();
      }
      
      private function closeHeroHandler(param1:MouseEvent) : void
      {
         super.close();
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
         addChild(this.standHeroModel);
         addChild(this.afterHeroModel);
         addChild(this.closeHeroShowBtn);
         addChild(this.natureSkillIcon);
         addChild(this.standHeroInfoMC);
         addChild(this.afterHeroInfoMC);
      }
      
      private function standModelRefresh() : void
      {
         var atk:int = 0;
         this.afterModelId = XmlManager.manlyHeroXML.children().(@needHeroTid == heroModelId).attribute("afterTransferTid");
         atk = int(MainData.getInstance().manlyData.judeHeroIsRageSkillModel(this.heroModelId));
         if(atk == 0)
         {
            this.standHeroModel.refresh(this.heroModelId);
         }
         else if(atk == 1)
         {
            this.standHeroModel.refresh(this.heroModelId,true);
         }
         else if(atk == 2)
         {
            this.standHeroModel.refresh(this.heroModelId,false,true);
         }
         atk = int(MainData.getInstance().manlyData.judeHeroIsRageSkillModel(this.afterModelId));
         if(atk == 0)
         {
            this.afterHeroModel.refresh(this.afterModelId);
         }
         else if(atk == 1)
         {
            this.afterHeroModel.refresh(this.afterModelId,true);
         }
         else if(atk == 2)
         {
            this.afterHeroModel.refresh(this.afterModelId,false,true);
         }
         this.afterHeroModel.toolTipContentClass;
      }
      
      public function initModel() : void
      {
         if(this.heroModelId == 0)
         {
            this.heroModelId = this.manlyHeroList.firstModeId;
         }
         this.addHeroManlyEffectMC();
         this.resetHeroProAndModelInfo(this.heroModelId);
         if(Boolean(this.nowTerrorLvSkin) && Boolean(this.nowTerrorLvSkin.parent))
         {
            this.nowTerrorLvSkin.parent.removeChild(this.nowTerrorLvSkin);
         }
         if(Boolean(this.afterTerrorLvSkin) && Boolean(this.afterTerrorLvSkin.parent))
         {
            this.afterTerrorLvSkin.parent.removeChild(this.afterTerrorLvSkin);
         }
         this.needGradeLb.x = 400;
         this.needHeroLvlLb.x = this.needGradeLb.x;
         if(this.needHeroLvl != 0)
         {
            this.needHeroLvlLb.text = StringUtil.substitute(Globalization.getString("manlyBackWin.14"),this.needHeroLvl);
         }
         else
         {
            this.needHeroLvlLb.text = StringUtil.substitute(Globalization.getString("manlyBackWin.15"));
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
         var talentId:int = 0;
         var afterHeroData:HeroDetailDataForWatch = null;
         var htid:int = param1;
         this.advHtid = htid;
         afterHtid = int(XmlManager.manlyHeroXML.children().(@needHeroTid == htid).attribute("afterTransferTid"));
         needGrade = int(XmlManager.manlyHeroXML.children().(@needHeroTid == htid).attribute("needDomineerlevel"));
         this.standModelRefresh();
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
         if(this.curHeroNatureData != null)
         {
            this.curHeroNatureData = null;
         }
         talentId = 0;
         talentId = int(XmlManager.heroTemplete.children().(@htid == afterHtid).attribute("talentId"));
         if(talentId != 0)
         {
            this.curHeroNatureData = new HeroNatureSkillData();
            this.curHeroNatureData.setInfo(afterHtid,talentId);
            this.natureSkillIcon.setData(this.curHeroNatureData);
            this.natureSkillIcon.visible = true;
         }
         else
         {
            this.natureSkillIcon.visible = false;
         }
         this.standHeroInfoMC.setInfo(needBirthHero,0);
         this.afterHeroInfoMC.setInfo(afterHeroData,0);
         this.getHakiGrade(htid);
         this.needGradeLb.text = StringUtil.substitute(Globalization.getString("manlyBackWin.13"),needGrade);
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
         var _loc6_:int = 0;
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
               _loc6_ = int(_loc2_.hakiInfo.xiuluo.level);
               this.hakiXiuluoLvl = _loc6_;
               this.st(this.hakiAttLvl,this.hakiDefLvl,this.hakiHpLvl,this.hakiXiuluoLvl);
            }
            else
            {
               this.hakiGrade = 0;
            }
         }
         this.standHeroModel.refresh(param1);
      }
      
      private function st(param1:int, param2:int, param3:int, param4:int) : void
      {
         var _loc5_:Array = [];
         _loc5_.push(param1);
         _loc5_.push(param2);
         _loc5_.push(param3);
         _loc5_.push(param4);
         _loc5_.sort(Array.NUMERIC);
         this.hakiGrade = int(_loc5_[0]);
      }
   }
}

