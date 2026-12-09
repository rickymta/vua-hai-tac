package pet.mvc.view.petInfo
{
   import flash.display.Sprite;
   import flash.text.TextFormat;
   import game.data.pet.PetData;
   import game.data.pet.PetSkillData;
   import game.items.ItemQualityInfo;
   import game.manager.UIManager;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.modules.town.view.PetAvatar;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.progressBar.ProgressBar;
   import pet.mvc.mc.SkillSlot;
   import util.ChineseString;
   import util.Globalization;
   
   public class PetGrowInfoMC extends Sprite
   {
      
      public var title:Label;
      
      public var txt_lv:Label;
      
      public var icon:PetAvatar;
      
      public var txt_petname:Label;
      
      public var txt_growLv:Label;
      
      public var txt_skillMaxLv:Label;
      
      public var txt_initSkillPoint:Label;
      
      public var txt_skillsMaxNum:Label;
      
      public var natureSkill:SkillSlot;
      
      public var newSkill:UIBox;
      
      private var pro_bar:ProgressBar;
      
      private var txt_bar:Label;
      
      public function PetGrowInfoMC()
      {
         var _loc1_:UISkin = null;
         super();
         _loc1_ = UIManager.getUISkin("petmodule_petrolebg");
         _loc1_.setSize(164,182);
         addChild(_loc1_);
         _loc1_ = UIManager.getUISkin("train_bg");
         _loc1_.y = 189;
         _loc1_.setSize(165,286);
         addChild(_loc1_);
         this.icon = new PetAvatar();
         this.icon.x = 60;
         this.icon.y = 146;
         addChild(this.icon);
         this.txt_lv = new Label("",TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.txt_lv.autoSize = "right";
         this.txt_lv.x = 3;
         this.txt_lv.y = 8;
         this.txt_lv.width = 56;
         addChild(this.txt_lv);
         this.txt_petname = new Label("",TextFormatLib.format_0xfff5ce_12px,[FilterLib.glow_0x272727]);
         this.txt_petname.x = 60;
         this.txt_petname.y = 8;
         addChild(this.txt_petname);
         this.pro_bar = new ProgressBar(UIManager.getUISkin("pro_green"),UIManager.getUISkin("pro_gray"));
         this.pro_bar.width = 130;
         this.pro_bar.x = 13;
         this.pro_bar.y = 167;
         addChild(this.pro_bar);
         _loc1_ = UIManager.getUISkin("pro_bg_battle");
         _loc1_.width = 136;
         _loc1_.x = 10;
         _loc1_.y = 164;
         addChild(_loc1_);
         this.txt_bar = this.createLabel("","center",132,12,162,TextFormatLib.format_0xFFFFFF_9px);
         this.createLabel(Globalization.getString("petSys.18"),"left",110,4,191,TextFormatLib.format_0xb9975b_12);
         this.txt_growLv = this.createLabel("","left",80,130,191,TextFormatLib.format_0x00FF00_12px);
         this.createLine(2,210,162);
         this.createLabel(Globalization.getString("petSys.19"),"left",110,4,212,TextFormatLib.format_0xb9975b_12);
         this.txt_skillMaxLv = this.createLabel("","left",80,130,212,TextFormatLib.format_0x00FF00_12px);
         this.createLine(2,231,162);
         this.createLabel(Globalization.getString("petSys.20"),"left",110,4,233,TextFormatLib.format_0xb9975b_12);
         this.txt_initSkillPoint = this.createLabel("","left",80,130,233,TextFormatLib.format_0x00FF00_12px);
         this.createLine(2,252,162);
         this.createLabel(Globalization.getString("petSys.21"),"left",110,4,254,TextFormatLib.format_0xb9975b_12);
         this.txt_skillsMaxNum = this.createLabel("","left",80,130,254,TextFormatLib.format_0x00FF00_12px);
         this.createLine(2,273,162);
         this.createLabel(Globalization.getString("petSys.22"),"left",110,4,275,TextFormatLib.format_0xb9975b_12);
         this.natureSkill = new SkillSlot(null,true);
         this.natureSkill.x = 98;
         this.natureSkill.y = 280;
         addChild(this.natureSkill);
         this.createLine(2,313,162);
         this.createLabel(Globalization.getString("petSys.23"),"left",110,4,316,TextFormatLib.format_0xb9975b_12);
         this.newSkill = new UIBox();
         this.newSkill.x = 4;
         this.newSkill.y = 337;
         this.newSkill.lineMaxChildrenNumber = 5;
         this.newSkill.rowMaxChildrenNumber = 3;
         this.newSkill.lineSpace = 4;
         this.newSkill.rowSpace = 2;
         addChild(this.newSkill);
      }
      
      public function createLine(param1:int, param2:int, param3:Number) : void
      {
         var _loc4_:UISkin = UIManager.getUISkin("line2");
         _loc4_.width = param3;
         _loc4_.x = param1;
         _loc4_.y = param2;
         addChild(_loc4_);
      }
      
      public function createLabel(param1:String, param2:String, param3:Number, param4:Number, param5:Number, param6:TextFormat, param7:Sprite = null) : Label
      {
         var _loc8_:Label = new Label(param1,param6,[FilterLib.glow_0x272727]);
         _loc8_.autoSize = param2;
         _loc8_.x = param4;
         _loc8_.y = param5;
         _loc8_.width = param3;
         if(param7)
         {
            param7.addChild(_loc8_);
         }
         else
         {
            addChild(_loc8_);
         }
         return _loc8_;
      }
      
      public function setData(param1:PetData) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:SkillSlot = null;
         this.txt_growLv.text = param1.grow_up_lv.toString();
         this.txt_skillMaxLv.text = param1.maxSkillLv.toString();
         this.txt_initSkillPoint.text = param1.base_comprehend.toString();
         this.txt_lv.text = "Lv." + param1.lv.toString();
         this.txt_petname.htmlText = "<font color=\"" + MessageReceive.parseColor(ItemQualityInfo.getQualityColor(param1.quality)) + "\">" + param1.name + "</font>";
         this.txt_skillsMaxNum.text = param1.maxSkillSlot.toString();
         this.pro_bar.updateProgressByVal(param1.grow_up_exp,param1.getPetNextGrowNeedValue());
         this.txt_bar.text = "GR " + this.localValue(param1.grow_up_exp) + "/" + this.localValue(param1.getPetNextGrowNeedValue());
         this.icon && this.icon.body && this.icon.body.dispose();
         this.icon && (this.icon.body = null);
         if(param1)
         {
            this.icon.x = 60;
            this.icon.y = 146;
            if(param1.petUIoffset.length == 2)
            {
               if(int(param1.petUIoffset[0]) > 10000)
               {
                  this.icon.x -= int(param1.petUIoffset[0]) - 10000;
               }
               else
               {
                  this.icon.x += int(param1.petUIoffset[0]);
               }
               if(int(param1.petUIoffset[1]) > 10000)
               {
                  this.icon.y -= int(param1.petUIoffset[1] - 10000);
               }
               else
               {
                  this.icon.y += int(param1.petUIoffset[1]);
               }
            }
         }
         this.icon.init(int(param1.action_tempID));
         this.icon.scaleX = 0.9;
         this.icon.scaleY = 0.9;
         this.natureSkill.icon.clear();
         this.newSkill.clearAllChild(this.newSkill);
         param1.natural_skills && this.natureSkill.setData(param1.getNatural_skill());
         if(param1.canLearnSkills)
         {
            _loc2_ = int(param1.canLearnSkills.length);
            _loc3_ = 0;
            while(_loc3_ < _loc2_)
            {
               _loc4_ = new SkillSlot();
               _loc4_.setData(new PetSkillData({
                  "id":param1.canLearnSkills[_loc3_],
                  "lv":1
               }));
               this.newSkill.addChild(_loc4_);
               _loc3_++;
            }
         }
      }
      
      public function updatePetLvInfo(param1:int) : void
      {
         this.txt_lv.text = "Lv." + param1.toString();
      }
      
      private function localValue(param1:int) : String
      {
         return ChineseString.numFloorToString(param1,100000);
      }
   }
}

