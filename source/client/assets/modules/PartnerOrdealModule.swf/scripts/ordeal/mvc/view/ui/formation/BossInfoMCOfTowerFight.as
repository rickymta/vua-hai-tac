package ordeal.mvc.view.ui.formation
{
   import flash.display.MovieClip;
   import flash.text.TextFieldAutoSize;
   import flash.utils.getDefinitionByName;
   import game.data.group.HeroDataUtil;
   import game.data.skill.SkillInfoADT;
   import game.events.PageNavigatorEvent;
   import game.manager.UIManager;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.propertyInfo.HeroStandAnimation;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.PageNavigator;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotTemplete;
   import mmo.ui.control.window.PopUpWindow;
   import ordeal.mvc.data.PertnerOrdealGiftInfoADT;
   import util.Globalization;
   
   public class BossInfoMCOfTowerFight extends PopUpWindow
   {
      
      public static const NAME:String = "ordeal.mvc.view.ui.formation.BossInfoMCOfTowerFight";
      
      public var txt_name:Label;
      
      public var img:HeroStandAnimation;
      
      public var label_bossFeature:Label;
      
      public var label_attacktype:Label;
      
      public var label_natureSkill:Label;
      
      public var txt_bossFeature:Label;
      
      public var skill1:SkillPaneMCOfTowerFight;
      
      public var skill2:SkillPaneMCOfTowerFight;
      
      public var pageNavigator:PageNavigator;
      
      public var slot1:Slot;
      
      public var slot2:Slot;
      
      public var slot3:Slot;
      
      public var txt_phy_att:Label;
      
      public var txt_phy_def:Label;
      
      public var txt_mag_att:Label;
      
      public var txt_mag_def:Label;
      
      public var txt_kil_att:Label;
      
      public var txt_kil_def:Label;
      
      public var phyattack_mc:UISprite;
      
      public var killattack_mc:UISprite;
      
      public var magicattack_mc:UISprite;
      
      public var killdefend_mc:UISprite;
      
      public var magicdefend_mc:UISprite;
      
      public var phydefend_mc:UISprite;
      
      public var skills:Array;
      
      public var propertyEffect:MovieClip;
      
      private var currentPage:uint;
      
      public function BossInfoMCOfTowerFight()
      {
         super(516,378);
         title = Globalization.getString("copy.77");
         var _loc1_:UISprite = new UISprite();
         this.addChild(_loc1_);
         _loc1_.x = 5;
         _loc1_.y = 30;
         var _loc2_:UISkin = UIManager.getUISkin("group_bg");
         _loc2_.setSize(184,320);
         _loc2_.y = 8;
         _loc1_.addChild(_loc2_);
         this.img = new HeroStandAnimation();
         this.img.y = 40;
         this.img.x = 27;
         _loc1_.addChild(this.img);
         this.slot1 = new Slot();
         this.slot1.x = 10;
         this.slot1.y = 270;
         _loc1_.addChild(this.slot1);
         this.slot2 = new Slot();
         this.slot2.x = 70;
         this.slot2.y = 270;
         _loc1_.addChild(this.slot2);
         this.slot3 = new Slot();
         this.slot3.x = 130;
         this.slot3.y = 270;
         _loc1_.addChild(this.slot3);
         this.txt_name = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.txt_name.autoSize = TextFieldAutoSize.CENTER;
         this.txt_name.x = 0;
         this.txt_name.y = 25;
         this.txt_name.width = 184;
         _loc1_.addChild(this.txt_name);
         var _loc3_:UISkin = UIManager.getUISkin("title_bg_2");
         _loc3_.width = 70;
         _loc3_.x = 184;
         _loc3_.y = 9;
         _loc1_.addChild(_loc3_);
         this.label_bossFeature = new Label(Globalization.guaiwujieshao,TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.label_bossFeature.x = 186;
         this.label_bossFeature.y = 10;
         _loc1_.addChild(this.label_bossFeature);
         var _loc4_:UISkin = UIManager.getUISkin("text_bg_2");
         _loc4_.setSize(316,76);
         _loc4_.x = 184;
         _loc4_.y = 34;
         _loc1_.addChild(_loc4_);
         this.txt_bossFeature = new Label("",TextFormatLib.format_0xFFF5CE_12px,[FilterLib.glow_0x272727]);
         this.txt_bossFeature.x = 200;
         this.txt_bossFeature.y = 36;
         this.txt_bossFeature.multiline = true;
         this.txt_bossFeature.wordWrap = true;
         this.txt_bossFeature.width = 304;
         _loc1_.addChild(this.txt_bossFeature);
         var _loc5_:UISkin = UIManager.getUISkin("title_bg_2");
         _loc5_.width = 70;
         _loc5_.x = 184;
         _loc5_.y = 112;
         _loc1_.addChild(_loc5_);
         this.label_natureSkill = new Label(Globalization.tianfu,TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.label_natureSkill.x = 200;
         this.label_natureSkill.y = 114;
         _loc1_.addChild(this.label_natureSkill);
         var _loc6_:UISkin = UIManager.getUISkin("text_bg_2");
         _loc6_.setSize(316,23);
         _loc6_.x = 184;
         _loc6_.y = 137;
         _loc1_.addChild(_loc6_);
         var _loc7_:Label = new Label(Globalization.wugong + "：",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc7_.x = 200;
         _loc7_.y = 140;
         _loc1_.addChild(_loc7_);
         this.phyattack_mc = new UISprite();
         this.phyattack_mc.x = 245;
         this.phyattack_mc.y = 142;
         _loc1_.addChild(this.phyattack_mc);
         var _loc8_:Label = new Label(Globalization.wufang + "：",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc8_.x = 340;
         _loc8_.y = 140;
         _loc1_.addChild(_loc8_);
         this.phydefend_mc = new UISprite();
         this.phydefend_mc.x = 385;
         this.phydefend_mc.y = 142;
         _loc1_.addChild(this.phydefend_mc);
         var _loc9_:Label = new Label(Globalization.bisha + "：",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc9_.x = 200;
         _loc9_.y = 160;
         _loc1_.addChild(_loc9_);
         this.killattack_mc = new UISprite();
         this.killattack_mc.x = 245;
         this.killattack_mc.y = 162;
         _loc1_.addChild(this.killattack_mc);
         var _loc10_:Label = new Label(Globalization.bifang + "：",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc10_.x = 340;
         _loc10_.y = 160;
         _loc1_.addChild(_loc10_);
         this.killdefend_mc = new UISprite();
         this.killdefend_mc.x = 385;
         this.killdefend_mc.y = 162;
         _loc1_.addChild(this.killdefend_mc);
         var _loc11_:UISkin = UIManager.getUISkin("text_bg_2");
         _loc11_.setSize(316,23);
         _loc11_.x = 184;
         _loc11_.y = 178;
         _loc1_.addChild(_loc11_);
         var _loc12_:Label = new Label(Globalization.mogong + "：",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc12_.x = 200;
         _loc12_.y = 180;
         _loc1_.addChild(_loc12_);
         this.magicattack_mc = new UISprite();
         this.magicattack_mc.x = 245;
         this.magicattack_mc.y = 182;
         _loc1_.addChild(this.magicattack_mc);
         var _loc13_:Label = new Label(Globalization.mofang + "：",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc13_.x = 340;
         _loc13_.y = 180;
         _loc1_.addChild(_loc13_);
         this.magicdefend_mc = new UISprite();
         this.magicdefend_mc.x = 385;
         this.magicdefend_mc.y = 182;
         _loc1_.addChild(this.magicdefend_mc);
         var _loc14_:UISkin = UIManager.getUISkin("title_bg_2");
         _loc14_.width = 70;
         _loc14_.x = 184;
         _loc14_.y = 204;
         _loc1_.addChild(_loc14_);
         this.label_attacktype = new Label(Globalization.jineng,TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.label_attacktype.x = 200;
         this.label_attacktype.y = 206;
         _loc1_.addChild(this.label_attacktype);
         var _loc15_:UISkin = UIManager.getUISkin("text_bg_2");
         _loc15_.setSize(316,52);
         _loc15_.x = 184;
         _loc15_.y = 230;
         _loc1_.addChild(_loc15_);
         var _loc16_:UISkin = UIManager.getUISkin("text_bg_2");
         _loc16_.setSize(316,52);
         _loc16_.x = 184;
         _loc16_.y = 284;
         _loc1_.addChild(_loc16_);
         this.skill1 = new SkillPaneMCOfTowerFight();
         this.skill1.x = 186;
         this.skill1.y = 232;
         _loc1_.addChild(this.skill1);
         this.skill2 = new SkillPaneMCOfTowerFight();
         this.skill2.x = 186;
         this.skill2.y = 286;
         _loc1_.addChild(this.skill2);
         this.pageNavigator = new PageNavigator();
         this.pageNavigator.x = 190;
         this.pageNavigator.y = 286;
         _loc1_.addChild(this.pageNavigator);
         this.pageNavigator.init(0,0);
         this.pageNavigator.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.changePage_Handler);
      }
      
      private function changePage_Handler(param1:PageNavigatorEvent) : void
      {
         var _loc3_:int = 0;
         var _loc4_:SkillInfoADT = null;
         this.currentPage = param1.currentPage;
         var _loc2_:uint = 0;
         while(_loc2_ < 2)
         {
            _loc3_ = (this.currentPage - 1) * 2 + _loc2_;
            if(Boolean(this.skills) && Boolean(this.skills[_loc3_]))
            {
               _loc4_ = this.skills[_loc3_];
               if(_loc4_.id != 0)
               {
                  this["skill" + (_loc2_ + 1)].visible = true;
                  this["skill" + (_loc2_ + 1)].txt_name.text = _loc4_.name;
                  this["skill" + (_loc2_ + 1)].txt_desc.text = _loc4_.des;
                  this["skill" + (_loc2_ + 1)].icon.setData(_loc4_.rangeIMGURL);
               }
            }
            else
            {
               this["skill" + (_loc2_ + 1)].visible = false;
            }
            _loc2_++;
         }
      }
      
      public function setData(param1:int, param2:String, param3:int, param4:String, param5:Array, param6:Array, param7:PertnerOrdealGiftInfoADT) : void
      {
         var _loc10_:SlotTemplete = null;
         this.txt_name.text = "Lv." + param3 + " " + param2;
         this.txt_name.textColor = HeroDataUtil.indexHeroNameColor(param1);
         this.txt_bossFeature.text = param4;
         this.img.refresh(param1);
         this.img.standMC && this.img.standMC.play();
         this.slot1.clearInfo();
         this.slot2.clearInfo();
         this.slot3.clearInfo();
         var _loc8_:int = param6.length + 1;
         var _loc9_:int = 1;
         while(_loc9_ < _loc8_)
         {
            if(param6[_loc9_ - 1])
            {
               _loc10_ = new SlotTemplete();
               _loc10_.tempID = param6[_loc9_ - 1];
               this["slot" + _loc9_].setItem(_loc10_,false,false,false,false);
            }
            _loc9_++;
         }
         this.skills = param5;
         if(param5.length > 2)
         {
            this.pageNavigator.visible = true;
         }
         else
         {
            this.pageNavigator.visible = false;
         }
         this.removeUI();
         this.addSSSMc(param7.stringOfAtt,this.phyattack_mc);
         this.phyattack_mc.setToolTip(param7.valueOfAtt.toString());
         this.addSSSMc(param7.stringOfAttDef,this.phydefend_mc);
         this.phydefend_mc.setToolTip(param7.valueOfAttDef.toString());
         this.addSSSMc(param7.stringOfKill,this.killattack_mc);
         this.killattack_mc.setToolTip(param7.valueOfKill.toString());
         this.addSSSMc(param7.stringOfKillDef,this.killdefend_mc);
         this.killdefend_mc.setToolTip(param7.valueOfKillDef.toString());
         this.addSSSMc(param7.stringOfMgi,this.magicattack_mc);
         this.magicattack_mc.setToolTip(param7.valueOfMgi.toString());
         this.addSSSMc(param7.stringOfMgiDef,this.magicdefend_mc);
         this.magicdefend_mc.setToolTip(param7.valueOfMgiDef.toString());
         this.pageNavigator.dispatchEvent(new PageNavigatorEvent(PageNavigatorEvent.PAGE_CHANGE,1));
         this.pageNavigator.init(1,Math.ceil(param5.length / 2));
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

