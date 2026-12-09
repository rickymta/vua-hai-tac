package peakedness.mvc.view.win
{
   import flash.display.MovieClip;
   import flash.utils.getDefinitionByName;
   import game.data.group.HeroDataUtil;
   import game.data.skill.SkillInfoADT;
   import game.manager.UIManager;
   import gameData.PeakednessGiftInfoADT;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.SlotTemplete;
   import util.Globalization;
   
   public class MonsterTips extends UISprite
   {
      
      private var txt_name:Label;
      
      private var _tf_N_skill:Label;
      
      private var _tf_K_skill:Label;
      
      private var skills:Array;
      
      private var phyattack_mc:UISprite;
      
      private var phydefend_mc:UISprite;
      
      private var killattack_mc:UISprite;
      
      private var killdefend_mc:UISprite;
      
      private var magicattack_mc:UISprite;
      
      private var magicdefend_mc:UISprite;
      
      public var propertyEffect:MovieClip;
      
      private var bg:UISkin;
      
      public function MonsterTips()
      {
         super();
         this.initUI();
      }
      
      private function initUI() : void
      {
         this.bg = UIManager.getUISkin("info_bg");
         this.bg.setSize(170,238);
         this.addChild(this.bg);
         this.txt_name = new Label("LV.",TextFormatLib.format_0xFFF5CE_12px);
         this.addChild(this.txt_name);
         this.txt_name.x = 22;
         this.txt_name.y = 4;
         this._tf_N_skill = new Label("普通技能：",TextFormatLib.format_0xFFF5CE_12px);
         this.addChild(this._tf_N_skill);
         this._tf_N_skill.x = 5;
         this._tf_N_skill.y = 110;
         this._tf_K_skill = new Label("怒气技能：",TextFormatLib.format_0xFFF5CE_12px);
         this.addChild(this._tf_K_skill);
         this._tf_K_skill.x = 5;
         this._tf_K_skill.y = 170;
         var _loc1_:Label = new Label(Globalization.wugong,TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.addChild(_loc1_);
         _loc1_.x = 10;
         _loc1_.y = 35;
         this.phyattack_mc = new UISprite();
         this.addChild(this.phyattack_mc);
         this.phyattack_mc.x = _loc1_.x + _loc1_.width;
         this.phyattack_mc.y = _loc1_.y + 2;
         _loc1_ = new Label(Globalization.wufang,TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.addChild(_loc1_);
         _loc1_.x = 90;
         _loc1_.y = 35;
         this.phydefend_mc = new UISprite();
         this.addChild(this.phydefend_mc);
         this.phydefend_mc.x = _loc1_.x + _loc1_.width;
         this.phydefend_mc.y = _loc1_.y + 2;
         _loc1_ = new Label(Globalization.bisha,TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.addChild(_loc1_);
         _loc1_.x = 10;
         _loc1_.y = 60;
         this.killattack_mc = new UISprite();
         this.addChild(this.killattack_mc);
         this.killattack_mc.x = _loc1_.x + _loc1_.width;
         this.killattack_mc.y = _loc1_.y + 2;
         _loc1_ = new Label(Globalization.bifang,TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.addChild(_loc1_);
         _loc1_.x = 90;
         _loc1_.y = 60;
         this.killdefend_mc = new UISprite();
         this.addChild(this.killdefend_mc);
         this.killdefend_mc.x = _loc1_.x + _loc1_.width;
         this.killdefend_mc.y = _loc1_.y + 2;
         _loc1_ = new Label(Globalization.mogong,TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.addChild(_loc1_);
         _loc1_.x = 10;
         _loc1_.y = 85;
         this.magicattack_mc = new UISprite();
         this.addChild(this.magicattack_mc);
         this.magicattack_mc.x = _loc1_.x + _loc1_.width;
         this.magicattack_mc.y = _loc1_.y + 2;
         _loc1_ = new Label(Globalization.mofang,TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.addChild(_loc1_);
         _loc1_.x = 90;
         _loc1_.y = 85;
         this.magicdefend_mc = new UISprite();
         this.addChild(this.magicdefend_mc);
         this.magicdefend_mc.x = _loc1_.x + _loc1_.width;
         this.magicdefend_mc.y = _loc1_.y + 2;
      }
      
      public function setData(param1:int, param2:String, param3:int, param4:String, param5:Array, param6:Array, param7:PeakednessGiftInfoADT) : void
      {
         var _loc10_:SlotTemplete = null;
         this.txt_name.text = "Lv." + param3 + " " + param2;
         this.txt_name.textColor = HeroDataUtil.indexHeroNameColor(param1);
         this.txt_name.x = (this.bg.width - this.txt_name.textWidth) / 2;
         if(param5.length >= 2)
         {
            this._tf_N_skill.width = 160;
            this._tf_N_skill.wordWrap = true;
            this._tf_N_skill.multiline = true;
            this._tf_N_skill.text = Globalization.getString("trainHero.18") + "：" + (param5[0] as SkillInfoADT).name + "\n" + (param5[0] as SkillInfoADT).des;
            this._tf_K_skill.width = 160;
            this._tf_K_skill.wordWrap = true;
            this._tf_K_skill.multiline = true;
            this._tf_K_skill.text = Globalization.getString("trainHero.19") + "：" + (param5[1] as SkillInfoADT).name + "\n" + (param5[1] as SkillInfoADT).des;
         }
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
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

