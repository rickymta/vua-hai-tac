package pet.mvc.view.petInfo
{
   import flash.display.Sprite;
   import flash.text.TextFieldAutoSize;
   import game.manager.UIManager;
   import game.modules.town.view.PetAvatar;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.progressBar.ProgressBar;
   import pet.mvc.mc.SkillSlot;
   import util.Globalization;
   
   public class PetInfoMC extends Sprite
   {
      
      public var title:Label;
      
      public var txt_lv:Label;
      
      public var icon:PetAvatar;
      
      public var txt_petname:Label;
      
      public var txt_exp:Label;
      
      public var bar:ProgressBar;
      
      public var skillList:UIBox;
      
      public var natrueSkill:SkillSlot;
      
      public var btn_upnatrueSkill:Button;
      
      public var txt_skillPoint:Label;
      
      public var txt_plus:ImgButton;
      
      public var btn_comprehend:Button;
      
      public var btn_lock:Button;
      
      public var btn_reset:Button;
      
      public var btn_reLife:Button;
      
      public var growBar:ProgressBar;
      
      public var txt_grow:Label;
      
      public const STATE_OPEN_NONE:int = 1;
      
      public const STATE_OPEN_PERSON:int = 2;
      
      public const STATE_UNOPEN:int = 3;
      
      public var petModuleBg:UISprite;
      
      public var petSkillBg:UISprite;
      
      public function PetInfoMC()
      {
         var _loc1_:UISkin = null;
         super();
         this.petModuleBg = new UISprite();
         addChild(this.petModuleBg);
         _loc1_ = UIManager.getUISkin("petmodule_petrolebg");
         _loc1_.setSize(189,183);
         _loc1_.x = 6;
         _loc1_.y = 10;
         this.petModuleBg.addChild(_loc1_);
         this.title = new Label("",TextFormatLib.format_0xfff5ce_14px,[FilterLib.glow_0x272727]);
         this.title.x = 170;
         this.title.y = -35;
         this.petModuleBg.addChild(this.title);
         this.icon = new PetAvatar();
         this.icon.x = 85;
         this.icon.y = 140;
         this.petModuleBg.addChild(this.icon);
         this.txt_petname = new Label("",TextFormatLib.format_0xFFF5CE_12px_s,[FilterLib.glow_0x272727]);
         this.txt_petname.x = 94;
         this.txt_petname.y = 20;
         this.petModuleBg.addChild(this.txt_petname);
         this.txt_lv = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.txt_lv.x = 48;
         this.txt_lv.y = 20;
         this.petModuleBg.addChild(this.txt_lv);
         this.bar = new ProgressBar(UIManager.getUISkin("pro_blue"),UIManager.getUISkin("pro_gray"));
         this.bar.width = 132;
         this.bar.x = 42;
         this.bar.y = 163;
         this.petModuleBg.addChild(this.bar);
         _loc1_ = UIManager.getUISkin("pro_bg_battle");
         _loc1_.width = 136;
         _loc1_.x = 39;
         _loc1_.y = 160;
         this.petModuleBg.addChild(_loc1_);
         this.txt_exp = new Label("",TextFormatLib.format_0xFFFFFF_9px,[FilterLib.glow_0x272727]);
         this.txt_exp.autoSize = TextFieldAutoSize.CENTER;
         this.txt_exp.x = 55;
         this.txt_exp.y = 158;
         this.txt_exp.width = 120;
         this.petModuleBg.addChild(this.txt_exp);
         this.growBar = new ProgressBar(UIManager.getUISkin("pro_blue"),UIManager.getUISkin("pro_gray"));
         this.growBar.width = 132;
         this.growBar.x = 42;
         this.growBar.y = 180;
         this.petModuleBg.addChild(this.growBar);
         _loc1_ = UIManager.getUISkin("pro_bg_battle");
         _loc1_.width = 136;
         _loc1_.x = 39;
         _loc1_.y = 177;
         this.petModuleBg.addChild(_loc1_);
         this.txt_grow = new Label("",TextFormatLib.format_0xFFFFFF_9px,[FilterLib.glow_0x272727]);
         this.txt_grow.autoSize = TextFieldAutoSize.CENTER;
         this.txt_grow.x = 50;
         this.txt_grow.y = 175;
         this.txt_grow.width = 120;
         this.petModuleBg.addChild(this.txt_grow);
         this.petSkillBg = new UISprite();
         addChild(this.petSkillBg);
         _loc1_ = UIManager.getUISkin("title_bg_2");
         _loc1_.setSize(66,26);
         _loc1_.x = 4;
         _loc1_.y = 198;
         this.petSkillBg.addChild(_loc1_);
         var _loc2_:Label = new Label(Globalization.jineng,TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         _loc2_.x = 16;
         _loc2_.y = 200;
         this.petSkillBg.addChild(_loc2_);
         _loc1_ = UIManager.getUISkin("text_bg");
         _loc1_.setSize(200,76);
         _loc1_.x = 5;
         _loc1_.y = 225;
         this.petSkillBg.addChild(_loc1_);
         _loc1_ = UIManager.getUISkin("text_bg");
         _loc1_.setSize(180,29);
         _loc1_.x = 15;
         _loc1_.y = 315;
         this.petSkillBg.addChild(_loc1_);
         this.skillList = new UIBox();
         this.skillList.lineMaxChildrenNumber = 6;
         this.skillList.x = 6;
         this.skillList.y = 230;
         this.petSkillBg.addChild(this.skillList);
         this.natrueSkill = new SkillSlot(UIManager.getUISkin("pet_natureSkill_bg"),true);
         this.natrueSkill.x = 165;
         this.natrueSkill.y = 194;
         this.petSkillBg.addChild(this.natrueSkill);
         this.btn_upnatrueSkill = new Button(Globalization.getString("petSys.123"),null,60,UIManager.getMultiUISkin("btn_topMenu"));
         this.btn_upnatrueSkill.setTextOffset(0,-2);
         this.btn_upnatrueSkill.x = 85;
         this.btn_upnatrueSkill.y = 198;
         this.btn_upnatrueSkill.visible = false;
         this.petSkillBg.addChild(this.btn_upnatrueSkill);
         var _loc3_:Label = new Label(Globalization.getString("pet.1"),TextFormatLib.format_0x00FF00_12px_verdana,[FilterLib.glow_0x272727]);
         _loc3_.x = 65;
         _loc3_.y = 320;
         this.petSkillBg.addChild(_loc3_);
         this.txt_skillPoint = new Label("",TextFormatLib.format_0x00FF00_12px_verdana,[FilterLib.glow_0x272727]);
         this.txt_skillPoint.x = 125;
         this.txt_skillPoint.y = 320;
         this.petSkillBg.addChild(this.txt_skillPoint);
         this.txt_plus = new ImgButton(UIManager.getMultiUISkin("plus"));
         this.txt_plus.x = 156;
         this.txt_plus.y = 318;
         this.petSkillBg.addChild(this.txt_plus);
         this.btn_comprehend = new Button(Globalization.getString("pet.16"),TextFormatLib.format_0xFFB932_12px,36,UIManager.getMultiUISkin("btn_topMenu"));
         this.btn_comprehend.setTextOffset(0,-2);
         this.petSkillBg.addChild(this.btn_comprehend);
         this.btn_lock = new Button(Globalization.getString("pet.17"),TextFormatLib.format_0xFFB932_12px,36,UIManager.getMultiUISkin("btn_topMenu"));
         this.btn_lock.setTextOffset(0,-2);
         this.petSkillBg.addChild(this.btn_lock);
         this.btn_reset = new Button(Globalization.getString("pet.18"),TextFormatLib.format_0xFFB932_12px,36,UIManager.getMultiUISkin("btn_topMenu"));
         this.btn_reset.setTextOffset(0,-2);
         this.petSkillBg.addChild(this.btn_reset);
         this.btn_reLife = new Button(Globalization.getString("pet.26"),TextFormatLib.format_0xFFB932_12px,36,UIManager.getMultiUISkin("btn_topMenu"));
         this.btn_reLife.setTextOffset(0,-2);
         this.petSkillBg.addChild(this.btn_reLife);
         this.btn_comprehend.x = 25;
         this.btn_lock.x = this.btn_comprehend.x + 40;
         this.btn_reset.x = this.btn_lock.x + 40;
         this.btn_reLife.x = this.btn_reset.x + 40;
         this.btn_comprehend.y = this.btn_reLife.y = this.btn_lock.y = this.btn_reset.y = 350;
      }
   }
}

