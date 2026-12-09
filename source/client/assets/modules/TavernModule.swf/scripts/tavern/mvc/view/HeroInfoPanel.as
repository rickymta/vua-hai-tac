package tavern.mvc.view
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.utils.getDefinitionByName;
   import game.data.group.HeroDataUtil;
   import game.data.group.HeroDetailData;
   import game.data.group.HeroGiftInfoADT;
   import game.data.skill.HeroSkillInfoADT;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.learnSkill.skillTooltip;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.propertyInfo.RecuriteHeroPropertyTip;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.propertyInfo.RoleHeroTooTip;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.roleHeroTransfor.NumberHelper;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.customTooltip.AbToolTipContainer;
   import tavern.mvc.mc.HeroInfoMC;
   import util.Globalization;
   
   public class HeroInfoPanel extends UISprite
   {
      
      private var infoMC:HeroInfoMC;
      
      private var propertyEffect:MovieClip;
      
      private var heroToolTip:AbToolTipContainer;
      
      private var _hero:HeroDetailData;
      
      public function HeroInfoPanel()
      {
         super();
         this.infoMC = new HeroInfoMC();
         addChild(this.infoMC);
      }
      
      public function setInfo(param1:HeroDetailData) : void
      {
         var _loc2_:HeroGiftInfoADT = null;
         var _loc3_:HeroSkillInfoADT = null;
         this.infoMC.headPos.clear();
         if(param1)
         {
            this.infoMC.headPos.setData(UrlManager.getHeroUrl(HeroDataUtil.indexHeroBigHeadImgBytid(param1.htid)));
            this.infoMC.headPos.addEventListener(MouseEvent.ROLL_OVER,this.rollOverHandler);
            this.infoMC.headPos.addEventListener(MouseEvent.ROLL_OUT,this.rollOutHandler);
            this._hero = param1;
            this.infoMC.name_txt.text = param1.name;
            this.infoMC.name_txt.textColor = HeroDataUtil.indexHeroNameColor(param1.htid);
            this.infoMC.lavel_txt.text = param1.level.toString();
            this.infoMC.strengthen_txt.text = Math.floor(param1.strength).toString();
            this.infoMC.strengthen_add_txt.text = "(" + param1.baseStrength + " + " + NumberHelper.getNumberString((param1.strength * 10 - Math.floor(param1.baseStrength) * 10) / 10,2) + ")";
            this.infoMC.agile_txt.text = Math.floor(param1.agile).toString();
            this.infoMC.agile_add_txt.text = "(" + param1.baseAgile + " + " + NumberHelper.getNumberString((param1.agile * 10 - Math.floor(param1.baseAgile) * 10) / 10,2) + ")";
            this.infoMC.intelligence_txt.text = Math.floor(param1.intelligence).toString();
            this.infoMC.intelligence_add_txt.text = "(" + param1.baseIntelligence + " + " + NumberHelper.getNumberString((param1.intelligence * 10 - Math.floor(param1.baseIntelligence) * 10) / 10,2) + ")";
            _loc2_ = param1.giftProperty;
            _loc3_ = param1.skillInfo;
            this.infoMC.name_txt.text = param1.name;
            this.infoMC.lavel_txt.text = "Lv." + param1.level.toString();
            this.infoMC.starLv.text = HeroDataUtil.getHeroStarLevel(param1.htid).toString();
            this.removeUI();
            this.addSSSMc(_loc2_.stringOfAtt,this.infoMC.phyattack_mc);
            this.infoMC.phyattack_mc.setToolTip(NumberHelper.getNumberString(_loc2_.valueOfAtt,3));
            this.addSSSMc(_loc2_.stringOfAttDef,this.infoMC.phydefend_mc);
            this.infoMC.phydefend_mc.setToolTip(NumberHelper.getNumberString(_loc2_.valueOfAttDef,3));
            this.addSSSMc(_loc2_.stringOfKill,this.infoMC.killattack_mc);
            this.infoMC.killattack_mc.setToolTip(NumberHelper.getNumberString(_loc2_.valueOfKill,3));
            this.addSSSMc(_loc2_.stringOfKillDef,this.infoMC.killdefend_mc);
            this.infoMC.killdefend_mc.setToolTip(NumberHelper.getNumberString(_loc2_.valueOfKillDef,3));
            this.addSSSMc(_loc2_.stringOfMgi,this.infoMC.magicattack_mc);
            this.infoMC.magicattack_mc.setToolTip(NumberHelper.getNumberString(_loc2_.valueOfMgi,3));
            this.addSSSMc(_loc2_.stringOfMgiDef,this.infoMC.magicdefend_mc);
            this.infoMC.magicdefend_mc.setToolTip(NumberHelper.getNumberString(_loc2_.valueOfMgiDef,3));
            this.infoMC.generalskill_mc.tooltipClass = skillTooltip;
            this.infoMC.angerskill_mc.tooltipClass = skillTooltip;
            if(param1.isRole)
            {
               _loc3_ = param1.skillInfo;
            }
            if(_loc3_.nomalSkill.name)
            {
               this.infoMC.generalskill_txt.text = _loc3_.nomalSkill.name;
               this.infoMC.generalskill_mc.showString = _loc3_.nomalSkill;
            }
            else
            {
               this.infoMC.generalskill_txt.text = Globalization.getString("user.8");
               this.infoMC.generalskill_mc.showString = null;
            }
            if(_loc3_.killSkill.name)
            {
               this.infoMC.angerskill_txt.text = _loc3_.killSkill.name;
               this.infoMC.angerskill_mc.showString = _loc3_.killSkill;
            }
            else
            {
               this.infoMC.angerskill_txt.text = Globalization.getString("user.8");
               this.infoMC.angerskill_mc.showString = null;
            }
         }
         else
         {
            this.infoMC.headPos.setData(UrlManager.getUnknowHero());
            this.infoMC.headPos.removeEventListener(MouseEvent.ROLL_OVER,this.rollOverHandler);
            this.infoMC.headPos.removeEventListener(MouseEvent.ROLL_OUT,this.rollOutHandler);
            this.infoMC.name_txt.text = "??";
            this.infoMC.lavel_txt.text = "Lv.??";
            this.infoMC.strengthen_txt.text = "??";
            this.infoMC.strengthen_add_txt.text = "";
            this.infoMC.agile_txt.text = "??";
            this.infoMC.agile_add_txt.text = "";
            this.infoMC.intelligence_txt.text = "??";
            this.infoMC.intelligence_add_txt.text = "";
            this.infoMC.name_txt.text = "??";
            this.infoMC.starLv.text = "??";
            this.infoMC.phyattack_mc.addChild(UIManager.getUISkin("unknowSkill"));
            this.infoMC.phyattack_mc.setToolTip("??");
            this.infoMC.phydefend_mc.addChild(UIManager.getUISkin("unknowSkill"));
            this.infoMC.phydefend_mc.setToolTip("??");
            this.infoMC.killattack_mc.addChild(UIManager.getUISkin("unknowSkill"));
            this.infoMC.killattack_mc.setToolTip("??");
            this.infoMC.killdefend_mc.addChild(UIManager.getUISkin("unknowSkill"));
            this.infoMC.killdefend_mc.setToolTip("??");
            this.infoMC.magicattack_mc.addChild(UIManager.getUISkin("unknowSkill"));
            this.infoMC.magicattack_mc.setToolTip("??");
            this.infoMC.magicdefend_mc.addChild(UIManager.getUISkin("unknowSkill"));
            this.infoMC.magicdefend_mc.setToolTip("??");
            this.removeUI();
            this.infoMC.generalskill_txt.text = "??";
            this.infoMC.angerskill_txt.text = "??";
            this.infoMC.generalskill_mc.tooltipClass = null;
            this.infoMC.angerskill_mc.tooltipClass = null;
            this.infoMC.generalskill_mc.showString = null;
            this.infoMC.angerskill_mc.showString = null;
         }
      }
      
      private function addSSSMc(param1:String, param2:UISprite) : void
      {
         var _loc3_:Class = getDefinitionByName(param1) as Class;
         if(param1.indexOf("SSSS") != -1)
         {
            this.propertyEffect = new _loc3_() as MovieClip;
            this.propertyEffect.y = 6;
            this.propertyEffect.x = 8;
            param2.addChild(this.propertyEffect);
         }
         else
         {
            param2.addChild(UIManager.getUISkin(param1));
         }
      }
      
      private function rollOutHandler(param1:MouseEvent) : void
      {
         this.heroToolTip && this.heroToolTip.parent && this.infoMC.removeChild(this.heroToolTip);
      }
      
      private function rollOverHandler(param1:MouseEvent) : void
      {
         if(this._hero.isRole)
         {
            this.heroToolTip = new RoleHeroTooTip();
            this.heroToolTip.show(this._hero.htid);
         }
         else
         {
            this.heroToolTip = new RecuriteHeroPropertyTip();
            this.heroToolTip.show(this._hero);
         }
         this.heroToolTip.x = param1.currentTarget.x + param1.currentTarget.width;
         this.heroToolTip.y = param1.currentTarget.y;
         this.infoMC.addChild(this.heroToolTip);
      }
      
      public function removeUI() : void
      {
         this.infoMC.phyattack_mc.numChildren && this.infoMC.phyattack_mc.removeChildAt(0);
         this.infoMC.phydefend_mc.numChildren && this.infoMC.phydefend_mc.removeChildAt(0);
         this.infoMC.killattack_mc.numChildren && this.infoMC.killattack_mc.removeChildAt(0);
         this.infoMC.killdefend_mc.numChildren && this.infoMC.killdefend_mc.removeChildAt(0);
         this.infoMC.magicattack_mc.numChildren && this.infoMC.magicattack_mc.removeChildAt(0);
         this.infoMC.magicdefend_mc.numChildren && this.infoMC.magicdefend_mc.removeChildAt(0);
      }
   }
}

