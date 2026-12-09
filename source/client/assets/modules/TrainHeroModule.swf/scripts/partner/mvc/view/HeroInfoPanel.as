package partner.mvc.view
{
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.utils.getDefinitionByName;
   import game.data.group.HeroDataUtil;
   import game.data.group.HeroDetailData;
   import game.data.group.HeroGiftInfoADT;
   import game.data.skill.HeroSkillInfoADT;
   import game.data.skill.SkillInfoADT;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.learnSkill.skillTooltip;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.propertyInfo.HeroPropertyToolTip;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.propertyInfo.RoleHeroTooTip;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.roleHeroTransfor.NumberHelper;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.customTooltip.AbToolTipContainer;
   import partner.mvc.mc.HeroInfoMC;
   import util.Globalization;
   
   public class HeroInfoPanel extends UISprite
   {
      
      public static const HERO_REBIRTH:String = "heroRebirth";
      
      private var infoMC:HeroInfoMC;
      
      private var _hero:HeroDetailData;
      
      private var propertyEffect:MovieClip;
      
      private var heroToolTip:AbToolTipContainer;
      
      public function HeroInfoPanel()
      {
         super();
         this.infoMC = new HeroInfoMC();
         addChild(this.infoMC);
         this.infoMC.btn_rebirth.addEventListener(MouseEvent.CLICK,this.heroRebirth_Handler);
         this.infoMC.btn_rebirth.setToolTip(Globalization.getString("trainHero.65"));
         this.clearInfo();
      }
      
      private function heroRebirth_Handler(param1:MouseEvent) : void
      {
         dispatchEvent(new Event(HERO_REBIRTH));
      }
      
      public function setInfo(param1:HeroDetailData, param2:int, param3:Boolean) : void
      {
         var _loc6_:SkillInfoADT = null;
         var _loc7_:String = null;
         this.infoMC.btn_rebirth.visible = !param3;
         this.infoMC.headPos.clear();
         this.infoMC.headPos.addEventListener(MouseEvent.ROLL_OVER,this.rollOverHandler);
         this.infoMC.headPos.addEventListener(MouseEvent.ROLL_OUT,this.rollOutHandler);
         this._hero = param1;
         this.infoMC.btn_rebirth.enabled = true;
         this.infoMC.headPos.setData(UrlManager.getHeroUrl(HeroDataUtil.indexHeroBigHeadImgBytid(param1.htid)));
         var _loc4_:HeroGiftInfoADT = param1.giftProperty;
         var _loc5_:HeroSkillInfoADT = param1.skillInfo;
         this.infoMC.name_txt.text = param1.name;
         this.infoMC.name_txt.textColor = HeroDataUtil.indexHeroNameColor(param1.htid);
         this.infoMC.lavel_txt.text = "Lv." + param1.level.toString();
         this.infoMC.strengthen_txt.text = Math.floor(param1.strength).toString();
         this.infoMC.strengthen_add_txt.text = "(" + param1.baseStrength + " + " + NumberHelper.getNumberString((param1.strength * 100 - Math.floor(param1.baseStrength) * 100) / 100,2) + ")";
         this.infoMC.agile_txt.text = Math.floor(param1.agile).toString();
         this.infoMC.agile_add_txt.text = "(" + param1.baseAgile + " + " + NumberHelper.getNumberString((param1.agile * 100 - Math.floor(param1.baseAgile) * 100) / 100,2) + ")";
         this.infoMC.intelligence_txt.text = Math.floor(param1.intelligence).toString();
         this.infoMC.intelligence_add_txt.text = "(" + param1.baseIntelligence + " + " + NumberHelper.getNumberString((param1.intelligence * 100 - Math.floor(param1.baseIntelligence) * 100) / 100,2) + ")";
         if(param1.isRole)
         {
            this.infoMC.label_rebirth.text = Globalization.getString("trainHero.67");
            _loc7_ = HeroDataUtil.indexNextTranforNeedLevel(param1.transfer_num + 1,param1.htid).toString();
            if(_loc7_ == "0")
            {
               this.infoMC.txt_rebirth.text = Globalization.getString("trainHero.72");
            }
            else
            {
               this.infoMC.txt_rebirth.text = _loc7_;
            }
         }
         else
         {
            this.infoMC.label_rebirth.text = Globalization.getString("trainHero.20");
            this.infoMC.txt_rebirth.text = param2.toString();
         }
         this.infoMC.starLv.text = HeroDataUtil.getHeroStarLevel(param1.htid).toString();
         this.removeUI();
         this.addSSSMc(_loc4_.stringOfAtt,this.infoMC.phyattack_mc);
         this.infoMC.phyattack_mc.setToolTip(NumberHelper.getNumberString(_loc4_.valueOfAtt,3));
         this.addSSSMc(_loc4_.stringOfAttDef,this.infoMC.phydefend_mc);
         this.infoMC.phydefend_mc.setToolTip(NumberHelper.getNumberString(_loc4_.valueOfAttDef,3));
         this.addSSSMc(_loc4_.stringOfKill,this.infoMC.killattack_mc);
         this.infoMC.killattack_mc.setToolTip(NumberHelper.getNumberString(_loc4_.valueOfKill,3));
         this.addSSSMc(_loc4_.stringOfKillDef,this.infoMC.killdefend_mc);
         this.infoMC.killdefend_mc.setToolTip(NumberHelper.getNumberString(_loc4_.valueOfKillDef,3));
         this.addSSSMc(_loc4_.stringOfMgi,this.infoMC.magicattack_mc);
         this.infoMC.magicattack_mc.setToolTip(NumberHelper.getNumberString(_loc4_.valueOfMgi,3));
         this.addSSSMc(_loc4_.stringOfMgiDef,this.infoMC.magicdefend_mc);
         this.infoMC.magicdefend_mc.setToolTip(NumberHelper.getNumberString(_loc4_.valueOfMgiDef,3));
         this.infoMC.generalskill_mc.tooltipClass = skillTooltip;
         this.infoMC.angerskill_mc.tooltipClass = skillTooltip;
         if(param1.isRole)
         {
            _loc6_ = param1.skillInfo.killSkill;
         }
         else
         {
            _loc6_ = _loc5_.killSkill;
         }
         if(_loc5_.nomalSkill.name)
         {
            this.infoMC.generalskill_txt.text = _loc5_.nomalSkill.name;
            this.infoMC.generalskill_mc.showString = _loc5_.nomalSkill;
         }
         else
         {
            this.infoMC.generalskill_mc.showString = null;
            this.infoMC.generalskill_txt.text = Globalization.getString("user.8");
         }
         this.infoMC.angerskill_txt.text = _loc6_.name != "" ? _loc6_.name : Globalization.getString("user.8");
         this.infoMC.angerskill_mc.showString = _loc6_;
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
      
      public function clearInfo() : void
      {
         this.infoMC.btn_rebirth.enabled = false;
         this.infoMC.headPos.clear();
         this.infoMC.name_txt.text = "";
         this.infoMC.lavel_txt.text = "";
         this.infoMC.strengthen_txt.text = "";
         this.infoMC.agile_txt.text = "";
         this.infoMC.intelligence_txt.text = "";
         this.infoMC.generalskill_txt.text = "";
         this.infoMC.angerskill_txt.text = "";
         this._hero && this._hero.unBindSetter("level",this.updateLevel);
         this.infoMC.angerskill_mc.unSetToolTip();
         this.infoMC.generalskill_mc.unSetToolTip();
         this.infoMC.headPos.removeEventListener(MouseEvent.ROLL_OVER,this.rollOverHandler);
         this.infoMC.headPos.removeEventListener(MouseEvent.ROLL_OUT,this.rollOutHandler);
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
         }
         else
         {
            this.heroToolTip = new HeroPropertyToolTip();
         }
         this.heroToolTip.x = param1.currentTarget.x + param1.currentTarget.width;
         this.heroToolTip.y = param1.currentTarget.y;
         this.heroToolTip.show(this._hero.htid);
         this.infoMC.addChild(this.heroToolTip);
      }
      
      public function updateLevel(param1:int, param2:int) : void
      {
         this.infoMC.lavel_txt.text = "Lv." + param1;
         this.infoMC.txt_rebirth.text = param2.toString();
      }
      
      override public function dispose() : void
      {
         this.infoMC.btn_rebirth.removeEventListener(MouseEvent.CLICK,this.heroRebirth_Handler);
         super.dispose();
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

