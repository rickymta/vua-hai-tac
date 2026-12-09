package game.modules.user.view.HeroInfoBoard.heroInfoPanel.precious
{
   import flash.display.Bitmap;
   import flash.text.TextFormat;
   import game.data.MainData;
   import game.data.group.HeroDetailData;
   import game.data.group.HeroPropertyADT;
   import game.manager.UIManager;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.learnSkill.SkillButton;
   import mmo.ext.color.ColorLib;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.customTooltip.AbToolTipContainer;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   import util.HTMLForTextField;
   
   public final class PreciousTooltip extends AbToolTipContainer
   {
      
      private var hid:uint;
      
      private var titleLabel:Label;
      
      private var levelLabel:Label;
      
      private var levelValue:Label;
      
      private var expLabel:Label;
      
      private var expValue:Label;
      
      private var needTransNumLabel:Label;
      
      private var needTransNumValue:Label;
      
      private var addPropertyLabel:Label;
      
      private var addPropertyValue:Label;
      
      private var canLearnSkillLabel:Label;
      
      private var canLearnSkillIcon:Bitmap;
      
      private var needLevelNumLabel:Label;
      
      private var needLevelNumValue:Label;
      
      private var skillName:Label;
      
      private var skillSlot:SkillButton;
      
      private var spliteSkin:UISkin;
      
      public function PreciousTooltip(param1:UISkin = null)
      {
         super(param1);
         resizeBackGroundSize(222,222);
         this.addUI();
      }
      
      override public function show(param1:Object = null) : void
      {
         var _loc4_:Vector.<HeroPropertyADT> = null;
         var _loc5_:int = 0;
         var _loc6_:String = null;
         var _loc7_:int = 0;
         var _loc2_:uint = uint(param1);
         var _loc3_:HeroDetailData = MainData.getInstance().groupData.indexHeroByHtid(_loc2_);
         if(_loc3_)
         {
            this.levelValue.text = _loc3_.preciousLevelString;
            this.expValue.text = _loc3_.preciousCurrentExp + "/" + _loc3_.preciousNextLevelExp;
            if(_loc3_.isRole)
            {
               resizeBackGroundSize(222,135);
               this.skillSlot.visible = false;
               this.skillName.text = "";
               this.canLearnSkillLabel.visible = false;
               this.needLevelNumLabel.visible = false;
               this.needLevelNumValue.visible = false;
               this.needTransNumLabel.visible = false;
               this.needTransNumValue.visible = false;
               this.needTransNumLabel.text = Globalization.getString("hero.33") + Globalization.getString("copy.1") + ": ";
               this.needTransNumValue.text = _loc3_.preciouseNeedTransNum.toString();
               this.titleLabel.text = Globalization.getString("hero.107");
               this.levelLabel.text = Globalization.getString("hero.110") + ": ";
               this.expLabel.text = Globalization.getString("hero.111") + ": ";
            }
            else
            {
               this.canLearnSkillLabel.visible = true;
               this.needLevelNumLabel.visible = true;
               this.needLevelNumValue.visible = true;
               this.skillSlot.visible = true;
               if(Boolean(_loc3_.techSkill) && _loc3_.techSkill.id > 0)
               {
                  resizeBackGroundSize(222,222);
                  this.canLearnSkillLabel.visible = true;
                  this.needLevelNumLabel.visible = true;
                  this.needLevelNumValue.visible = true;
                  this.skillSlot.tid = _loc3_.techSkill.id;
                  this.skillName.visible = true;
                  this.skillName.text = _loc3_.techSkill.name;
               }
               else
               {
                  resizeBackGroundSize(222,135);
                  this.skillName.text = Globalization.getString("user.8");
                  this.skillName.visible = false;
                  this.skillSlot.reset();
                  this.skillSlot.visible = false;
                  this.canLearnSkillLabel.visible = false;
                  this.needLevelNumLabel.visible = false;
                  this.needLevelNumValue.visible = false;
                  this.needTransNumLabel.visible = false;
                  this.needTransNumValue.visible = false;
               }
               this.needLevelNumValue.text = Globalization.getString("copy.1") + ": " + _loc3_.preciouseLearnSkillNeedLevel;
               this.titleLabel.text = Globalization.getString("hero.30");
               this.levelLabel.text = Globalization.getString("hero.39") + ": ";
               this.expLabel.text = Globalization.getString("hero.40") + ": ";
            }
            _loc4_ = _loc3_.preciouseAddPropertiesList;
            _loc5_ = int(_loc4_.length);
            _loc6_ = "";
            _loc7_ = 0;
            while(_loc7_ < _loc5_)
            {
               if(_loc7_ == 2)
               {
                  _loc6_ += "\n";
               }
               _loc6_ += HTMLForTextField.getFontTag(_loc4_[_loc7_].propertyName + ":" + _loc4_[_loc7_].propertyValue,65280,12) + "  ";
               _loc7_++;
            }
            if(_loc5_ > 0)
            {
               this.addPropertyValue.htmlText = _loc6_;
            }
            else
            {
               this.addPropertyValue.htmlText = Globalization.getString("user.8");
            }
            if(this.addPropertyValue.width >= 115)
            {
               this.bgSkin.width = 250;
            }
         }
      }
      
      private function addUI() : void
      {
         this.spliteSkin = UIManager.getUISkin("split_line");
         this.spliteSkin.width = 200;
         this.spliteSkin.x = 10;
         this.spliteSkin.y = 35;
         this.addChild(this.spliteSkin);
         this.titleLabel = new Label(Globalization.getString("hero.30"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.titleLabel.x = 90;
         this.titleLabel.y = 14;
         this.addChild(this.titleLabel);
         this.levelLabel = new Label(Globalization.getString("hero.39") + ": ",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.levelLabel.x = 14;
         this.levelLabel.y = 42;
         this.addChild(this.levelLabel);
         this.levelValue = new Label("Lv.0",TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.levelValue.x = 100;
         this.levelValue.y = 42;
         this.addChild(this.levelValue);
         this.expLabel = new Label(Globalization.getString("hero.40") + ": ",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.expLabel.x = 14;
         this.expLabel.y = 64;
         this.addChild(this.expLabel);
         this.expValue = new Label("125/300",TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.expValue.x = 100;
         this.expValue.y = 64;
         this.addChild(this.expValue);
         this.needTransNumLabel = new Label(Globalization.getString("hero.33") + Globalization.getString("trainHero.21") + ":",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.needTransNumLabel.x = 14;
         this.needTransNumLabel.y = 86;
         this.needTransNumValue = new Label("0" + Globalization.getString("hero.41"),TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.needTransNumValue.x = 100;
         this.needTransNumValue.y = 86;
         this.addPropertyLabel = new Label(Globalization.getString("hero.32") + ":",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.addPropertyLabel.x = 14;
         this.addPropertyLabel.y = 86;
         this.addChild(this.addPropertyLabel);
         this.addPropertyValue = new Label("1000" + Globalization.getString("sail.52"),TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.addPropertyValue.x = 100;
         this.addPropertyValue.y = 86;
         this.addChild(this.addPropertyValue);
         this.needLevelNumLabel = new Label(Globalization.getString("hero.35"),TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.needLevelNumLabel.x = 12;
         this.needLevelNumLabel.y = 158;
         this.addChild(this.needLevelNumLabel);
         this.needLevelNumValue = new Label(Globalization.getString("copy.1") + ": 0",TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.needLevelNumValue.x = 19;
         this.needLevelNumValue.y = 173;
         this.addChild(this.needLevelNumValue);
         this.canLearnSkillLabel = new Label(Globalization.getString("hero.42") + ":",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.canLearnSkillLabel.x = 14;
         this.canLearnSkillLabel.y = 130;
         this.addChild(this.canLearnSkillLabel);
         this.skillSlot = new SkillButton(0,false);
         this.skillSlot.x = 114;
         this.skillSlot.y = 130;
         this.addChild(this.skillSlot);
         var _loc1_:TextFormat = new TextFormat("Verdana",12,ColorLib.cyanBlue);
         _loc1_.align = "center";
         this.skillName = new Label("",_loc1_,[FilterLib.glow_0x272727],false);
         this.skillName.width = 52;
         this.skillName.maxChars = 4;
         this.skillName.x = 112;
         this.skillName.y = 186;
         this.addChild(this.skillName);
      }
   }
}

