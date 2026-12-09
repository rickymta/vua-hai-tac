package attackongeneralsteammodule.mvc.view.components
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.utils.getDefinitionByName;
   import game.data.group.HeroDataUtil;
   import game.data.group.HeroDetailData;
   import game.data.skill.HeroSkillInfoADT;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.learnSkill.skillTooltip;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.propertyInfo.RecuriteHeroPropertyTip;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.propertyInfo.RoleHeroTooTip;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.roleHeroTransfor.NumberHelper;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.customTooltip.AbToolTipContainer;
   import util.Globalization;
   
   public class AttackHeroInfoPanel extends UISprite
   {
      
      private var infoMC:AttackHeroInfoMC;
      
      private const BASE:uint = 10000;
      
      private var propertyEffect:MovieClip;
      
      private var heroToolTip:AbToolTipContainer;
      
      private var _hero:HeroDetailData;
      
      private var valueOfAtt:Number;
      
      private var valueOfAttDef:Number;
      
      private var valueOfMgi:Number;
      
      private var valueOfMgiDef:Number;
      
      private var valueOfKill:Number;
      
      private var valueOfKillDef:Number;
      
      private var stringOfAtt:String;
      
      private var stringOfAttDef:String;
      
      private var stringOfMgi:String;
      
      private var stringOfMgiDef:String;
      
      private var stringOfKill:String;
      
      private var stringOfKillDef:String;
      
      public function AttackHeroInfoPanel()
      {
         super();
         this.infoMC = new AttackHeroInfoMC();
         addChild(this.infoMC);
      }
      
      public function setInfo(param1:HeroDetailData, param2:int) : void
      {
         var xml:XML = null;
         var skill:HeroSkillInfoADT = null;
         var hero:HeroDetailData = param1;
         var id:int = param2;
         this.infoMC.angerskill_mc.showString = null;
         this.infoMC.generalskill_mc.showString = null;
         if(id == 0)
         {
            if(hero)
            {
               this._hero = hero;
               this.infoMC.strengthen_txt.text = Math.floor(hero.strength).toString();
               this.infoMC.strengthen_add_txt.text = "(" + hero.baseStrength + " + " + NumberHelper.getNumberString((hero.strength * 10 - Math.floor(hero.baseStrength) * 10) / 10,2) + ")";
               this.infoMC.agile_txt.text = Math.floor(hero.agile).toString();
               this.infoMC.agile_add_txt.text = "(" + hero.baseAgile + " + " + NumberHelper.getNumberString((hero.agile * 10 - Math.floor(hero.baseAgile) * 10) / 10,2) + ")";
               this.infoMC.intelligence_txt.text = Math.floor(hero.intelligence).toString();
               this.infoMC.intelligence_add_txt.text = "(" + hero.baseIntelligence + " + " + NumberHelper.getNumberString((hero.intelligence * 10 - Math.floor(hero.baseIntelligence) * 10) / 10,2) + ")";
               xml = XmlManager.heroTemplete.elements().(@htid == hero.htid)[0];
               this.valueOfAtt = int(xml.@phyFDmgRatio) / this.BASE;
               this.valueOfAttDef = xml.@phyFEptRatio / this.BASE;
               this.valueOfKill = xml.@killFDmgRatio / this.BASE;
               this.valueOfKillDef = xml.@killFEptRatio / this.BASE;
               this.valueOfMgi = xml.@mgcFDmgRatio / this.BASE;
               this.valueOfMgiDef = xml.@mgcFEptRatio / this.BASE;
               this.stringOfAtt = HeroDataUtil.getHeroAttGiftLevelString(this.valueOfAtt);
               this.stringOfAttDef = HeroDataUtil.getHeroDefGiftLevelString(this.valueOfAttDef);
               this.stringOfKill = HeroDataUtil.getHeroAttGiftLevelString(this.valueOfKill);
               this.stringOfKillDef = HeroDataUtil.getHeroDefGiftLevelString(this.valueOfKillDef);
               this.stringOfMgi = HeroDataUtil.getHeroAttGiftLevelString(this.valueOfMgi);
               this.stringOfMgiDef = HeroDataUtil.getHeroDefGiftLevelString(this.valueOfMgiDef);
               skill = hero.skillInfo;
               this.removeUI();
               this.addSSSMc(this.stringOfAtt,this.infoMC.phyattack_mc);
               this.infoMC.phyattack_mc.setToolTip(NumberHelper.getNumberString(this.valueOfAtt,3));
               this.addSSSMc(this.stringOfAttDef,this.infoMC.phydefend_mc);
               this.infoMC.phydefend_mc.setToolTip(NumberHelper.getNumberString(this.valueOfAttDef,3));
               this.addSSSMc(this.stringOfKill,this.infoMC.killattack_mc);
               this.infoMC.killattack_mc.setToolTip(NumberHelper.getNumberString(this.valueOfKill,3));
               this.addSSSMc(this.stringOfKillDef,this.infoMC.killdefend_mc);
               this.infoMC.killdefend_mc.setToolTip(NumberHelper.getNumberString(this.valueOfKillDef,3));
               this.addSSSMc(this.stringOfMgi,this.infoMC.magicattack_mc);
               this.infoMC.magicattack_mc.setToolTip(NumberHelper.getNumberString(this.valueOfMgi,3));
               this.addSSSMc(this.stringOfMgiDef,this.infoMC.magicdefend_mc);
               this.infoMC.magicdefend_mc.setToolTip(NumberHelper.getNumberString(this.valueOfMgiDef,3));
               this.infoMC.generalskill_mc.tooltipClass = skillTooltip;
               this.infoMC.angerskill_mc.tooltipClass = skillTooltip;
               if(hero.isRole)
               {
                  skill = hero.skillInfo;
               }
               if(skill.nomalSkill.name)
               {
                  this.infoMC.generalskill_txt.text = skill.nomalSkill.name;
                  this.infoMC.generalskill_mc.showString = skill.nomalSkill;
               }
               else
               {
                  this.infoMC.generalskill_txt.text = Globalization.getString("user.8");
                  this.infoMC.generalskill_mc.showString = null;
               }
               if(skill.killSkill.name)
               {
                  this.infoMC.angerskill_txt.text = skill.killSkill.name;
                  this.infoMC.angerskill_mc.showString = skill.killSkill;
               }
               else
               {
                  this.infoMC.angerskill_txt.text = Globalization.getString("user.8");
               }
            }
         }
         else
         {
            this.infoMC.strengthen_txt.text = "??";
            this.infoMC.strengthen_add_txt.text = "";
            this.infoMC.agile_txt.text = "??";
            this.infoMC.agile_add_txt.text = "";
            this.infoMC.intelligence_txt.text = "??";
            this.infoMC.intelligence_add_txt.text = "";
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
         }
      }
      
      private function addSSSMc(param1:String, param2:UISprite) : void
      {
         var _loc3_:Class = getDefinitionByName(param1) as Class;
         if(param1.indexOf("SSSS") != -1)
         {
            this.propertyEffect = new _loc3_() as MovieClip;
            this.propertyEffect.y = 6;
            this.propertyEffect.x = 12;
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

