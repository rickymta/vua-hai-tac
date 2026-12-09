package pet.mvc.view.depot
{
   import flash.display.Sprite;
   import flash.text.TextFieldAutoSize;
   import game.manager.UIManager;
   import game.modules.town.view.PetAvatar;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.progressBar.ProgressBar;
   import pet.mvc.mc.SkillSlot;
   import util.Globalization;
   
   public class DepotPetInfoMC extends Sprite
   {
      
      public var title:Label;
      
      public var txt_lv:Label;
      
      public var icon:PetAvatar;
      
      public var txt_petname:Label;
      
      public var txt_exp:Label;
      
      public var bar:ProgressBar;
      
      public var skillList:UIBox;
      
      public var natrueSkill:SkillSlot;
      
      public var txt_skillPoint:Label;
      
      public var btn_sell:Button;
      
      public var btn_getOutPet:Button;
      
      public var btn_changeEgg:Button;
      
      public const STATE_OPEN_NONE:int = 1;
      
      public const STATE_OPEN_PERSON:int = 2;
      
      public const STATE_UNOPEN:int = 3;
      
      public var growBar:ProgressBar;
      
      public var txt_grow:Label;
      
      public function DepotPetInfoMC()
      {
         var _loc1_:UISkin = null;
         super();
         _loc1_ = UIManager.getUISkin("pane_bg");
         _loc1_.setSize(186,466);
         addChild(_loc1_);
         _loc1_ = UIManager.getUISkin("petmodule_petrolebg");
         _loc1_.x = 11;
         _loc1_.y = 28;
         addChild(_loc1_);
         this.title = new Label(Globalization.getString("pet.15"),TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         this.title.autoSize = "center";
         this.title.x = 5;
         this.title.y = 3;
         this.title.width = 178;
         addChild(this.title);
         this.txt_lv = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.txt_lv.autoSize = "right";
         this.txt_lv.x = 15;
         this.txt_lv.y = 34;
         this.txt_lv.width = 55;
         addChild(this.txt_lv);
         this.txt_petname = new Label("",TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         this.txt_petname.x = 72;
         this.txt_petname.y = 34;
         addChild(this.txt_petname);
         this.icon = new PetAvatar();
         this.icon.x = 80;
         this.icon.y = 158;
         _loc1_ = UIManager.getUISkin("title_bg_2");
         _loc1_.setSize(66,26);
         _loc1_.x = 4;
         _loc1_.y = 212;
         addChild(_loc1_);
         _loc1_ = UIManager.getUISkin("text_bg");
         _loc1_.setSize(170,116);
         _loc1_.x = 4;
         _loc1_.y = 237;
         addChild(_loc1_);
         var _loc2_:Label = new Label(Globalization.jineng,TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc2_.x = 16;
         _loc2_.y = 216;
         addChild(_loc2_);
         this.bar = new ProgressBar(UIManager.getUISkin("pro_blue"),UIManager.getUISkin("pro_gray"));
         this.bar.width = 132;
         this.bar.x = 24;
         this.bar.y = 181;
         addChild(this.bar);
         _loc1_ = UIManager.getUISkin("pro_bg_battle");
         _loc1_.width = 136;
         _loc1_.x = 22;
         _loc1_.y = 178;
         addChild(_loc1_);
         this.txt_exp = new Label("",TextFormatLib.format_0xFFFFFF_9px,[FilterLib.glow_0x272727]);
         this.txt_exp.autoSize = TextFieldAutoSize.CENTER;
         this.txt_exp.x = 28;
         this.txt_exp.y = 176;
         this.txt_exp.width = 120;
         addChild(this.txt_exp);
         this.growBar = new ProgressBar(UIManager.getUISkin("pro_green"),UIManager.getUISkin("pro_gray"));
         this.growBar.width = 132;
         this.growBar.x = 24;
         this.growBar.y = 196;
         addChild(this.growBar);
         _loc1_ = UIManager.getUISkin("pro_bg_battle");
         _loc1_.width = 136;
         _loc1_.x = 22;
         _loc1_.y = 193;
         addChild(_loc1_);
         this.txt_grow = new Label("",TextFormatLib.format_0xFFFFFF_9px,[FilterLib.glow_0x272727]);
         this.txt_grow.autoSize = TextFieldAutoSize.CENTER;
         this.txt_grow.x = 28;
         this.txt_grow.y = 191;
         this.txt_grow.width = 120;
         addChild(this.txt_grow);
         this.skillList = new UIBox();
         this.skillList.x = 12;
         this.skillList.y = 241;
         this.skillList.rowSpace = 4;
         this.skillList.lineSpace = 8;
         addChild(this.skillList);
         this.natrueSkill = new SkillSlot(UIManager.getUISkin("pet_natureSkill_bg"),true);
         this.natrueSkill.x = 146;
         this.natrueSkill.y = 317;
         addChild(this.natrueSkill);
         _loc1_ = UIManager.getUISkin("text_bg");
         _loc1_.setSize(140,29);
         _loc1_.x = 17;
         _loc1_.y = 379;
         addChild(_loc1_);
         var _loc3_:Label = new Label(Globalization.getString("pet.1"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc3_.x = 49;
         _loc3_.y = 384;
         addChild(_loc3_);
         this.txt_skillPoint = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.txt_skillPoint.x = 109;
         this.txt_skillPoint.y = 384;
         addChild(this.txt_skillPoint);
         this.btn_sell = new Button(Globalization.getString("pet.27"),TextFormatLib.format_0xFFB932_12px,50,UIManager.getMultiUISkin("btn_topMenu"));
         this.btn_sell.setTextOffset(0,-2);
         this.btn_sell.x = 8;
         this.btn_sell.y = 420;
         addChild(this.btn_sell);
         this.btn_getOutPet = new Button(Globalization.getString("petSys.57"),TextFormatLib.format_0xFFB932_12px,50,UIManager.getMultiUISkin("btn_topMenu"));
         this.btn_getOutPet.setTextOffset(0,-2);
         this.btn_getOutPet.x = 124;
         this.btn_getOutPet.y = 420;
         addChild(this.btn_getOutPet);
         this.btn_changeEgg = new Button(Globalization.getString("petSys.121"),TextFormatLib.format_0xFFB932_12px,50,UIManager.getMultiUISkin("btn_topMenu"));
         this.btn_changeEgg.setTextOffset(0,-2);
         this.btn_changeEgg.x = 66;
         this.btn_changeEgg.y = 420;
         addChild(this.btn_changeEgg);
         this.btn_changeEgg.setToolTip(Globalization.getString("petSys.118"));
      }
   }
}

