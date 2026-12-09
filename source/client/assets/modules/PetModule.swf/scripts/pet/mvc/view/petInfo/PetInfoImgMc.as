package pet.mvc.view.petInfo
{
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
   
   public class PetInfoImgMc extends UISprite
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
      
      public var growBar:ProgressBar;
      
      public var txt_grow:Label;
      
      public const STATE_OPEN_NONE:int = 1;
      
      public const STATE_OPEN_PERSON:int = 2;
      
      public const STATE_UNOPEN:int = 3;
      
      public var petModuleBg:UISprite;
      
      public var petSkillBg:UISprite;
      
      public var petKill:Button;
      
      public function PetInfoImgMc()
      {
         var _loc1_:UISkin = null;
         super();
         this.petModuleBg = new UISprite();
         addChild(this.petModuleBg);
         _loc1_ = UIManager.getUISkin("petmodule_petrolebg");
         _loc1_.setSize(162,183);
         _loc1_.x = 6;
         _loc1_.y = 10;
         this.petModuleBg.addChild(_loc1_);
         this.txt_petname = new Label("",TextFormatLib.format_0xFFF5CE_12px_s,[FilterLib.glow_0x272727]);
         this.txt_petname.autoSize = "center";
         this.txt_petname.x = 7;
         this.txt_petname.y = 20;
         this.txt_petname.width = 160;
         this.petModuleBg.addChild(this.txt_petname);
         this.icon = new PetAvatar();
         this.icon.x = 70;
         this.icon.y = 160;
         this.bar = new ProgressBar(UIManager.getUISkin("pro_blue"),UIManager.getUISkin("pro_gray"));
         this.bar.width = 132;
         this.bar.x = 22;
         this.bar.y = 155;
         this.petModuleBg.addChild(this.bar);
         _loc1_ = UIManager.getUISkin("pro_bg_battle");
         _loc1_.width = 136;
         _loc1_.x = 19;
         _loc1_.y = 152;
         this.petModuleBg.addChild(_loc1_);
         this.txt_exp = new Label("",TextFormatLib.format_0xFFFFFF_9px,[FilterLib.glow_0x272727]);
         this.txt_exp.autoSize = TextFieldAutoSize.CENTER;
         this.txt_exp.x = 35;
         this.txt_exp.y = 150;
         this.txt_exp.width = 120;
         this.petModuleBg.addChild(this.txt_exp);
         this.petKill = new Button(Globalization.getString("deputyPet.41"),TextFormatLib.format_0xFFB932_12px,36,UIManager.getMultiUISkin("btn_topMenu"));
         this.petKill.setTextOffset(0,-2);
         this.petKill.x = 60;
         this.petKill.y = 223;
         this.petKill.height = 20;
         this.petKill.width = 70;
         addChild(this.petKill);
         this.petModuleBg.x = 4;
         this.petModuleBg.y = 26;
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
         _loc1_.setSize(160,86);
         _loc1_.x = 5;
         _loc1_.y = 252;
         this.petSkillBg.addChild(_loc1_);
         _loc1_ = UIManager.getUISkin("text_bg");
         _loc1_.setSize(160,29);
         _loc1_.x = 5;
         _loc1_.y = 342;
         this.petSkillBg.addChild(_loc1_);
         this.skillList = new UIBox();
         this.skillList.lineMaxChildrenNumber = 5;
         this.skillList.x = 6;
         this.skillList.y = 230;
         this.petSkillBg.addChild(this.skillList);
         this.natrueSkill = new SkillSlot(UIManager.getUISkin("pet_natureSkill_bg"),true);
         this.natrueSkill.x = 135;
         this.natrueSkill.y = 194;
         this.petSkillBg.addChild(this.natrueSkill);
         this.btn_upnatrueSkill = new Button(Globalization.getString("petSys.123"),null,60,UIManager.getMultiUISkin("btn_topMenu"));
         this.btn_upnatrueSkill.setTextOffset(0,-2);
         this.btn_upnatrueSkill.x = 71;
         this.btn_upnatrueSkill.y = 198;
         this.btn_upnatrueSkill.visible = false;
         this.petSkillBg.addChild(this.btn_upnatrueSkill);
         var _loc3_:Label = new Label(Globalization.getString("pet.1"),TextFormatLib.format_0x00FF00_12px_verdana,[FilterLib.glow_0x272727]);
         _loc3_.x = 49;
         _loc3_.y = 347;
         this.petSkillBg.addChild(_loc3_);
         this.txt_skillPoint = new Label("",TextFormatLib.format_0x00FF00_12px_verdana,[FilterLib.glow_0x272727]);
         this.txt_skillPoint.x = 109;
         this.txt_skillPoint.y = 347;
         this.petSkillBg.addChild(this.txt_skillPoint);
         this.txt_plus = new ImgButton(UIManager.getMultiUISkin("plus"));
         this.txt_plus.x = 138;
         this.txt_plus.y = 345;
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
         this.btn_comprehend.x = 10;
         this.btn_lock.x = this.btn_comprehend.x + 60;
         this.btn_reset.x = this.btn_lock.x + 60;
         this.btn_comprehend.y = this.btn_lock.y = this.btn_reset.y = 380;
         this.petSkillBg.x = 166;
         this.petSkillBg.y = -157;
      }
   }
}

