package manlymodule.mvc.view.components
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.utils.getDefinitionByName;
   import game.data.MainData;
   import game.data.group.HeroDataUtil;
   import game.data.skill.HeroSkillInfoADT;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.learnSkill.skillTooltip;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.propertyInfo.RecuriteHeroPropertyTip;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.propertyInfo.RoleHeroTooTip;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.roleHeroTransfor.NumberHelper;
   import game.modules.user.view.ToolTipArea;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.customTooltip.AbToolTipContainer;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class StandHeroProInfo extends UISprite
   {
      
      public var angerskill_txt:Label;
      
      public var magicattack_mc:UISprite;
      
      public var intelligence_label:Label;
      
      public var strengthen_label:Label;
      
      public var killattack_mc:UISprite;
      
      public var intelligence_txt:Label;
      
      public var title2_txt:Label;
      
      public var generalskill_label:Label;
      
      public var title3_txt:Label;
      
      public var killdefend_mc:UISprite;
      
      public var phydefend_mc:UISprite;
      
      public var killdefend_label:Label;
      
      public var name_txt:Label;
      
      public var phyattack_label:Label;
      
      public var title1_txt:Label;
      
      public var magicattack_label:Label;
      
      public var agile_txt:Label;
      
      public var angerskill_label:Label;
      
      public var magicdefend_mc:UISprite;
      
      public var killattack_label:Label;
      
      public var lavel_txt:Label;
      
      public var generalskill_txt:Label;
      
      public var phydefend_label:Label;
      
      public var agile_label:Label;
      
      public var btn_rebirth:Button;
      
      public var magicdefend_label:Label;
      
      public var phyattack_mc:UISprite;
      
      public var strengthen_txt:Label;
      
      public var starLv:Label;
      
      public var generalskill_mc:ToolTipArea;
      
      public var angerskill_mc:ToolTipArea;
      
      private var titleX:int = 125;
      
      private var titleBgX:int = 110;
      
      private var titleBgX2:int = 295;
      
      private var propertyEffect:MovieClip;
      
      private var heroToolTip:AbToolTipContainer;
      
      private var _hero:*;
      
      public function StandHeroProInfo(param1:Boolean = true)
      {
         var _loc2_:UISkin = null;
         var _loc3_:UISkin = null;
         super();
         if(param1)
         {
            _loc2_ = UIManager.getUISkin("manlyAdvBg2");
            _loc2_.x = this.titleBgX;
         }
         else
         {
            _loc2_ = UIManager.getUISkin("manlyAdvBg3");
            _loc2_.x = this.titleBgX2;
         }
         _loc2_.y = 12;
         addChild(_loc2_);
         _loc3_ = UIManager.getUISkin("ManlymBallBgBig");
         _loc3_.x = 110;
         _loc3_.y = 33;
         _loc3_.height = 25;
         _loc3_.width = 270;
         addChild(_loc3_);
         _loc3_ = UIManager.getUISkin("ManlymBallBgBig");
         _loc3_.x = 110;
         _loc3_.y = 90;
         _loc3_.height = 45;
         _loc3_.width = 270;
         addChild(_loc3_);
         _loc3_ = UIManager.getUISkin("ManlymBallBgBig");
         _loc3_.x = 110;
         _loc3_.y = 160;
         _loc3_.height = 25;
         _loc3_.width = 270;
         addChild(_loc3_);
         var _loc4_:int = 37;
         this.title1_txt = new Label(Globalization.getString("trainHero.6"),TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         if(param1)
         {
            this.title1_txt.x = this.titleX;
         }
         else
         {
            this.title1_txt.x = this.titleX + 210;
         }
         this.title1_txt.y = 14;
         addChild(this.title1_txt);
         this.strengthen_label = new Label(Globalization.getString("trainHero.7"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.strengthen_label.x = 115;
         this.strengthen_label.y = _loc4_;
         addChild(this.strengthen_label);
         this.agile_label = new Label(Globalization.getString("trainHero.8"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.agile_label.x = this.strengthen_label.x + 88;
         this.agile_label.y = _loc4_;
         addChild(this.agile_label);
         this.intelligence_label = new Label(Globalization.getString("trainHero.9"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.intelligence_label.x = this.agile_label.x + 88;
         this.intelligence_label.y = _loc4_;
         addChild(this.intelligence_label);
         this.strengthen_txt = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.strengthen_txt.x = this.strengthen_label.x + 35;
         this.strengthen_txt.y = _loc4_;
         addChild(this.strengthen_txt);
         this.agile_txt = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.agile_txt.x = this.agile_label.x + 35;
         this.agile_txt.y = _loc4_;
         addChild(this.agile_txt);
         this.intelligence_txt = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.intelligence_txt.x = this.intelligence_label.x + 35;
         this.intelligence_txt.y = _loc4_;
         addChild(this.intelligence_txt);
         if(param1)
         {
            this.agile_txt.textColor = 16759090;
            this.intelligence_txt.textColor = 16759090;
            this.strengthen_txt.textColor = 16759090;
         }
         else
         {
            this.agile_txt.textColor = 65280;
            this.intelligence_txt.textColor = 65280;
            this.strengthen_txt.textColor = 65280;
         }
         if(param1)
         {
            _loc2_ = UIManager.getUISkin("manlyAdvBg2");
            _loc2_.x = this.titleBgX;
         }
         else
         {
            _loc2_ = UIManager.getUISkin("manlyAdvBg3");
            _loc2_.x = this.titleBgX2;
         }
         _loc2_.y = 67;
         addChild(_loc2_);
         this.title2_txt = new Label(Globalization.getString("trainHero.10"),TextFormatLib.format_0xf1f0b3_12px,[FilterLib.glow_0x272727]);
         if(param1)
         {
            this.title2_txt.x = this.titleX;
         }
         else
         {
            this.title2_txt.x = this.titleX + 210;
         }
         this.title2_txt.y = 69;
         addChild(this.title2_txt);
         this.phyattack_label = new Label(Globalization.getString("trainHero.11"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.phyattack_label.x = 115;
         this.phyattack_label.y = 92;
         addChild(this.phyattack_label);
         this.killattack_label = new Label(Globalization.getString("trainHero.12"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.killattack_label.x = this.phyattack_label.x + 80;
         this.killattack_label.y = 92;
         addChild(this.killattack_label);
         this.magicattack_label = new Label(Globalization.getString("trainHero.13"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.magicattack_label.x = this.killattack_label.x + 80;
         this.magicattack_label.y = 92;
         addChild(this.magicattack_label);
         this.phyattack_mc = new UISprite();
         this.phyattack_mc.x = this.phyattack_label.x + 32;
         this.phyattack_mc.y = this.phyattack_label.y + 3;
         addChild(this.phyattack_mc);
         this.killattack_mc = new UISprite();
         this.killattack_mc.x = this.killattack_label.x + 32;
         this.killattack_mc.y = this.killattack_label.y + 3;
         addChild(this.killattack_mc);
         this.magicattack_mc = new UISprite();
         this.magicattack_mc.x = this.magicattack_label.x + 32;
         this.magicattack_mc.y = this.magicattack_label.y + 3;
         addChild(this.magicattack_mc);
         this.phydefend_label = new Label(Globalization.getString("trainHero.14"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.phydefend_label.x = this.phyattack_label.x;
         this.phydefend_label.y = 114;
         addChild(this.phydefend_label);
         this.killdefend_label = new Label(Globalization.getString("trainHero.15"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.killdefend_label.x = this.killattack_label.x;
         this.killdefend_label.y = 114;
         addChild(this.killdefend_label);
         this.magicdefend_label = new Label(Globalization.getString("trainHero.16"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.magicdefend_label.x = this.magicattack_label.x;
         this.magicdefend_label.y = 114;
         addChild(this.magicdefend_label);
         this.phydefend_mc = new UISprite();
         this.phydefend_mc.x = this.phydefend_label.x + 32;
         this.phydefend_mc.y = this.phydefend_label.y + 3;
         addChild(this.phydefend_mc);
         this.killdefend_mc = new UISprite();
         this.killdefend_mc.x = this.killdefend_label.x + 32;
         this.killdefend_mc.y = this.killdefend_label.y + 3;
         addChild(this.killdefend_mc);
         this.magicdefend_mc = new UISprite();
         this.magicdefend_mc.x = this.magicdefend_label.x + 32;
         this.magicdefend_mc.y = this.magicdefend_label.y + 3;
         addChild(this.magicdefend_mc);
         if(param1)
         {
            _loc2_ = UIManager.getUISkin("manlyAdvBg2");
            _loc2_.x = this.titleBgX;
         }
         else
         {
            _loc2_ = UIManager.getUISkin("manlyAdvBg3");
            _loc2_.x = this.titleBgX2;
         }
         _loc2_.y = 137;
         addChild(_loc2_);
         var _loc5_:int = 163;
         this.title3_txt = new Label(Globalization.getString("trainHero.17"),TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         if(param1)
         {
            this.title3_txt.x = this.titleX;
         }
         else
         {
            this.title3_txt.x = this.titleX + 210;
         }
         this.title3_txt.y = 139;
         addChild(this.title3_txt);
         this.generalskill_label = new Label(Globalization.getString("trainHero.18"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.generalskill_label.x = 115;
         this.generalskill_label.y = _loc5_;
         addChild(this.generalskill_label);
         this.angerskill_label = new Label(Globalization.getString("trainHero.19"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.angerskill_label.x = this.generalskill_label.x + 128;
         this.angerskill_label.y = _loc5_;
         addChild(this.angerskill_label);
         this.generalskill_mc = new ToolTipArea(80,20);
         this.generalskill_mc.x = 172;
         this.generalskill_mc.y = _loc5_;
         addChild(this.generalskill_mc);
         this.generalskill_txt = new Label("",TextFormatLib.format_0xFFFFFF_12px,[FilterLib.glow_0x272727]);
         this.generalskill_mc.addChild(this.generalskill_txt);
         this.angerskill_mc = new ToolTipArea(80,20);
         this.angerskill_mc.x = this.generalskill_mc.x + 128;
         this.angerskill_mc.y = _loc5_;
         addChild(this.angerskill_mc);
         this.angerskill_txt = new Label("",TextFormatLib.format_0x00a8ff_12px,[FilterLib.glow_0x272727]);
         this.angerskill_mc.addChild(this.angerskill_txt);
      }
      
      public function setInfo(param1:*, param2:int, param3:int = 0, param4:Boolean = false) : void
      {
         var tianfu:* = undefined;
         var skill:HeroSkillInfoADT = null;
         var stringOfAtt:String = null;
         var stringOfAttDef:String = null;
         var stringOfKill:String = null;
         var stringOfKillDef:String = null;
         var stringOfMgi:String = null;
         var stringOfMgiDef:String = null;
         var curatt:Number = NaN;
         var curattDef:Number = NaN;
         var curkill:Number = NaN;
         var curkillDef:Number = NaN;
         var curmgi:Number = NaN;
         var curmgiDef:Number = NaN;
         var BASE:int = 0;
         var fromxml:XML = null;
         var valueOfAtt:Number = NaN;
         var valueOfAttDef:Number = NaN;
         var valueOfKill:Number = NaN;
         var valueOfKillDef:Number = NaN;
         var valueOfMgi:Number = NaN;
         var valueOfMgiDef:Number = NaN;
         var hero:* = param1;
         var id:int = param2;
         var curHeroHtid:int = param3;
         var isAfter:Boolean = param4;
         this.angerskill_mc.showString = null;
         this.generalskill_mc.showString = null;
         if(id == 0)
         {
            if(MainData.getInstance().groupData.roleModle.htid == curHeroHtid)
            {
               hero = MainData.getInstance().groupData.roleModle;
            }
            if(hero)
            {
               this._hero = hero;
               if(isAfter)
               {
                  MainData.getInstance().manlyData.getNextLvArr();
                  this.strengthen_txt.text = Math.floor(hero.strength + Number(MainData.getInstance().manlyData.addValueRole(3) / 100)).toString();
                  this.agile_txt.text = Math.floor(hero.agile + Number(MainData.getInstance().manlyData.addValueRole(4) / 100)).toString();
                  this.intelligence_txt.text = Math.floor(hero.intelligence + Number(MainData.getInstance().manlyData.addValueRole(5) / 100)).toString();
               }
               else
               {
                  this.strengthen_txt.text = Math.floor(hero.strength).toString();
                  this.agile_txt.text = Math.floor(hero.agile).toString();
                  this.intelligence_txt.text = Math.floor(hero.intelligence).toString();
               }
               tianfu = hero.giftProperty;
               skill = hero.skillInfo;
               this.removeUI();
               if(MainData.getInstance().groupData.roleModle.htid == curHeroHtid)
               {
                  if(isAfter)
                  {
                     MainData.getInstance().manlyData.getNextLvArr();
                     curatt = Number(Math.round((tianfu.valueOfAtt + MainData.getInstance().manlyData.addValueRole(35)) * 1000) / 1000);
                     curattDef = Number(Math.round((tianfu.valueOfAttDef + MainData.getInstance().manlyData.addValueRole(36)) * 1000) / 1000);
                     curkill = Number(Math.round((tianfu.valueOfKill + MainData.getInstance().manlyData.addValueRole(37)) * 1000) / 1000);
                     curkillDef = Number(Math.round((tianfu.valueOfKillDef + MainData.getInstance().manlyData.addValueRole(38)) * 1000) / 1000);
                     curmgi = Number(Math.round((tianfu.valueOfMgi + MainData.getInstance().manlyData.addValueRole(39)) * 1000) / 1000);
                     curmgiDef = Number(Math.round((tianfu.valueOfMgiDef + MainData.getInstance().manlyData.addValueRole(40)) * 1000) / 1000);
                     stringOfAtt = HeroDataUtil.getHeroAttGiftLevelString(curatt);
                     stringOfAttDef = HeroDataUtil.getHeroDefGiftLevelString(curattDef);
                     stringOfKill = HeroDataUtil.getHeroAttGiftLevelString(curkill);
                     stringOfKillDef = HeroDataUtil.getHeroDefGiftLevelString(curkillDef);
                     stringOfMgi = HeroDataUtil.getHeroAttGiftLevelString(curmgi);
                     stringOfMgiDef = HeroDataUtil.getHeroDefGiftLevelString(curmgiDef);
                     this.setMcValue(stringOfAtt,curatt,stringOfAttDef,curattDef,stringOfKill,curkill,stringOfKillDef,curkillDef,stringOfMgi,curmgi,stringOfMgiDef,curmgiDef,4);
                  }
                  else
                  {
                     stringOfAtt = tianfu.stringOfAtt;
                     stringOfAttDef = tianfu.stringOfAttDef;
                     stringOfKill = tianfu.stringOfKill;
                     stringOfKillDef = tianfu.stringOfKillDef;
                     stringOfMgi = tianfu.stringOfMgi;
                     stringOfMgiDef = tianfu.stringOfMgiDef;
                     this.setMcValue(stringOfAtt,tianfu.valueOfAtt,stringOfAttDef,tianfu.valueOfAttDef,stringOfKill,tianfu.valueOfKill,stringOfKillDef,tianfu.valueOfKillDef,stringOfMgi,tianfu.valueOfMgi,stringOfMgiDef,tianfu.valueOfMgiDef,4);
                  }
               }
               else
               {
                  BASE = 10000;
                  fromxml = XmlManager.heroTemplete.elements().(@htid == _hero.htid)[0];
                  valueOfAtt = int(fromxml.@phyFDmgRatio) / BASE;
                  valueOfAttDef = fromxml.@phyFEptRatio / BASE;
                  valueOfKill = fromxml.@killFDmgRatio / BASE;
                  valueOfKillDef = fromxml.@killFEptRatio / BASE;
                  valueOfMgi = fromxml.@mgcFDmgRatio / BASE;
                  valueOfMgiDef = fromxml.@mgcFEptRatio / BASE;
                  stringOfAtt = HeroDataUtil.getHeroAttGiftLevelString(valueOfAtt);
                  stringOfAttDef = HeroDataUtil.getHeroDefGiftLevelString(valueOfAttDef);
                  stringOfKill = HeroDataUtil.getHeroAttGiftLevelString(valueOfKill);
                  stringOfKillDef = HeroDataUtil.getHeroDefGiftLevelString(valueOfKillDef);
                  stringOfMgi = HeroDataUtil.getHeroAttGiftLevelString(valueOfMgi);
                  stringOfMgiDef = HeroDataUtil.getHeroDefGiftLevelString(valueOfMgiDef);
                  this.setMcValue(stringOfAtt,valueOfAtt,stringOfAttDef,valueOfAttDef,stringOfKill,valueOfKill,stringOfKillDef,valueOfKillDef,stringOfMgi,valueOfMgi,stringOfMgiDef,valueOfMgiDef,3);
               }
               this.generalskill_mc.tooltipClass = skillTooltip;
               this.angerskill_mc.tooltipClass = skillTooltip;
               if(hero.isRole)
               {
                  skill = hero.skillInfo;
               }
               if(skill.nomalSkill.name)
               {
                  this.generalskill_txt.text = skill.nomalSkill.name;
                  this.generalskill_mc.showString = skill.nomalSkill;
               }
               else
               {
                  this.generalskill_txt.text = Globalization.getString("user.8");
                  this.generalskill_mc.showString = null;
               }
               if(skill.killSkill.name)
               {
                  this.angerskill_txt.text = skill.killSkill.name;
                  this.angerskill_mc.showString = skill.killSkill;
               }
               else
               {
                  this.angerskill_txt.text = Globalization.getString("user.8");
               }
            }
         }
         else
         {
            this.strengthen_txt.text = "??";
            this.agile_txt.text = "??";
            this.intelligence_txt.text = "??";
            this.phyattack_mc.addChild(UIManager.getUISkin("unknowSkill"));
            this.phyattack_mc.setToolTip("??");
            this.phydefend_mc.addChild(UIManager.getUISkin("unknowSkill"));
            this.phydefend_mc.setToolTip("??");
            this.killattack_mc.addChild(UIManager.getUISkin("unknowSkill"));
            this.killattack_mc.setToolTip("??");
            this.killdefend_mc.addChild(UIManager.getUISkin("unknowSkill"));
            this.killdefend_mc.setToolTip("??");
            this.magicattack_mc.addChild(UIManager.getUISkin("unknowSkill"));
            this.magicattack_mc.setToolTip("??");
            this.magicdefend_mc.addChild(UIManager.getUISkin("unknowSkill"));
            this.magicdefend_mc.setToolTip("??");
            this.removeUI();
            this.generalskill_txt.text = "??";
            this.angerskill_txt.text = "??";
            this.generalskill_mc.tooltipClass = null;
            this.angerskill_mc.tooltipClass = null;
         }
      }
      
      private function setMcValue(param1:String, param2:Number, param3:String, param4:Number, param5:String, param6:Number, param7:String, param8:Number, param9:String, param10:Number, param11:String, param12:Number, param13:int) : void
      {
         this.addSSSMc(param1,this.phyattack_mc);
         this.phyattack_mc.setToolTip(NumberHelper.getNumberString(param2,param13));
         this.addSSSMc(param3,this.phydefend_mc);
         this.phydefend_mc.setToolTip(NumberHelper.getNumberString(param4,param13));
         this.addSSSMc(param5,this.killattack_mc);
         this.killattack_mc.setToolTip(NumberHelper.getNumberString(param6,param13));
         this.addSSSMc(param7,this.killdefend_mc);
         this.killdefend_mc.setToolTip(NumberHelper.getNumberString(param8,param13));
         this.addSSSMc(param9,this.magicattack_mc);
         this.magicattack_mc.setToolTip(NumberHelper.getNumberString(param10,param13));
         this.addSSSMc(param11,this.magicdefend_mc);
         this.magicdefend_mc.setToolTip(NumberHelper.getNumberString(param12,param13));
      }
      
      private function addSSSMc(param1:String, param2:UISprite) : void
      {
         var _loc3_:Class = getDefinitionByName(param1) as Class;
         if(param1.indexOf("SSSS") != -1)
         {
            this.propertyEffect = new _loc3_() as MovieClip;
            this.propertyEffect.y = 7;
            this.propertyEffect.x = 15;
            param2.addChild(this.propertyEffect);
         }
         else
         {
            param2.addChild(UIManager.getUISkin(param1));
         }
      }
      
      private function rollOutHandler(param1:MouseEvent) : void
      {
         this.heroToolTip && this.heroToolTip.parent && removeChild(this.heroToolTip);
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
         addChild(this.heroToolTip);
      }
      
      public function removeUI() : void
      {
         this.phyattack_mc.numChildren && this.phyattack_mc.removeChildAt(0);
         this.phydefend_mc.numChildren && this.phydefend_mc.removeChildAt(0);
         this.killattack_mc.numChildren && this.killattack_mc.removeChildAt(0);
         this.killdefend_mc.numChildren && this.killdefend_mc.removeChildAt(0);
         this.magicattack_mc.numChildren && this.magicattack_mc.removeChildAt(0);
         this.magicdefend_mc.numChildren && this.magicdefend_mc.removeChildAt(0);
      }
   }
}

