package pet.mvc.view.deputyCompound
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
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
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import pet.mvc.mc.SkillSlot;
   import util.ChineseString;
   import util.Globalization;
   
   public class PetCompoundInfoPane extends PopUpWindow
   {
      
      public static const NAME:String = "PetCompoundInfoPane";
      
      public var txt_lv:Label;
      
      public var icon:PetAvatar;
      
      public var txt_petname:Label;
      
      public var txt_growLv:Label;
      
      public var txt_skillMaxLv:Label;
      
      public var txt_initSkillPoint:Label;
      
      public var txt_skillsMaxNum:Label;
      
      public var natureSkill:SkillSlot;
      
      public var newSkill:UIBox;
      
      public var sureBtn:Button;
      
      public var deseTxt:Label;
      
      public function PetCompoundInfoPane()
      {
         super(394,360);
         setTitleImageData(UIManager.getUISkin("deputy_Pet").bitmapData);
         var _loc1_:UISkin = UIManager.getUISkin("text_bg_19");
         _loc1_.setSize(380,290);
         _loc1_.x = 5;
         _loc1_.y = 30;
         addChild(_loc1_);
         bg = UIManager.getUISkin("petmodule_petrolebg");
         bg.setSize(164,182);
         bg.x = 20;
         bg.y = 40;
         addChild(bg);
         bg = UIManager.getUISkin("train_bg");
         bg.y = 40;
         bg.x = 205;
         bg.setSize(165,270);
         addChild(bg);
         this.txt_lv = new Label("",TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.txt_lv.autoSize = "right";
         this.txt_lv.x = 23;
         this.txt_lv.y = 48;
         this.txt_lv.width = 56;
         addChild(this.txt_lv);
         this.txt_petname = new Label("",TextFormatLib.format_0xfff5ce_12px,[FilterLib.glow_0x272727]);
         this.txt_petname.x = 80;
         this.txt_petname.y = 48;
         addChild(this.txt_petname);
         this.icon = new PetAvatar();
         this.icon.x = 80;
         this.icon.y = 186;
         addChild(this.icon);
         this.createLabel(Globalization.getString("deputyPet.22"),"left",110,209,42,TextFormatLib.format_0xb9975b_12);
         this.txt_growLv = this.createLabel("","left",80,335,42,TextFormatLib.format_0x00FF00_12px);
         this.createLine(207,61,162);
         this.createLabel(Globalization.getString("petSys.19"),"left",110,209,63,TextFormatLib.format_0xb9975b_12);
         this.txt_skillMaxLv = this.createLabel("","left",80,335,63,TextFormatLib.format_0x00FF00_12px);
         this.createLine(207,82,162);
         this.createLabel(Globalization.getString("petSys.20"),"left",110,209,84,TextFormatLib.format_0xb9975b_12);
         this.txt_initSkillPoint = this.createLabel("","left",80,335,84,TextFormatLib.format_0x00FF00_12px);
         this.createLine(207,103,162);
         this.createLabel(Globalization.getString("petSys.21"),"left",110,209,105,TextFormatLib.format_0xb9975b_12);
         this.txt_skillsMaxNum = this.createLabel("","left",80,335,105,TextFormatLib.format_0x00FF00_12px);
         this.createLine(207,124,162);
         this.createLabel(Globalization.getString("petSys.22"),"left",110,209,126,TextFormatLib.format_0xb9975b_12);
         this.natureSkill = new SkillSlot(null,true);
         this.natureSkill.x = 303;
         this.natureSkill.y = 131;
         addChild(this.natureSkill);
         this.createLine(207,164,162);
         this.createLabel(Globalization.getString("petSys.23"),"left",110,209,167,TextFormatLib.format_0xb9975b_12);
         this.newSkill = new UIBox();
         this.newSkill.x = 209;
         this.newSkill.y = 188;
         this.newSkill.lineMaxChildrenNumber = 5;
         this.newSkill.rowMaxChildrenNumber = 3;
         this.newSkill.lineSpace = 4;
         this.newSkill.rowSpace = 2;
         addChild(this.newSkill);
         var _loc2_:UISkin = UIManager.getUISkin("text_bg3");
         _loc2_.x = 15;
         _loc2_.y = 230;
         _loc2_.setSize(162,79);
         addChild(_loc2_);
         this.deseTxt = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.deseTxt.x = 22;
         this.deseTxt.y = 233;
         this.deseTxt.width = 150;
         this.deseTxt.wordWrap = true;
         this.deseTxt.multiline = true;
         addChild(this.deseTxt);
         this.sureBtn = new Button(Globalization.getString("answerAct.4"),TextFormatLib.format_0xFFB932_12px_center,70,UIManager.getMultiUISkin("button_big"));
         this.sureBtn.x = 150;
         this.sureBtn.y = 320;
         addChild(this.sureBtn);
         this.sureBtn.addEventListener(MouseEvent.CLICK,this.suerClickHandler);
      }
      
      private function suerClickHandler(param1:MouseEvent) : void
      {
         this.close();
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
      
      override public function show(param1:Object) : void
      {
         super.show(param1);
         this.setData(param1 as PetData);
      }
      
      public function setData(param1:PetData) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:SkillSlot = null;
         this.txt_growLv.text = param1.lv.toString();
         this.txt_skillMaxLv.text = param1.maxSkillLv.toString();
         this.txt_initSkillPoint.text = param1.base_comprehend.toString();
         if(param1.lv == 0)
         {
            param1.lv += 1;
         }
         this.txt_lv.text = "Lv." + param1.lv.toString();
         this.txt_petname.htmlText = "<font color=\"" + MessageReceive.parseColor(ItemQualityInfo.getQualityColor(param1.quality)) + "\">" + param1.name + "</font>";
         this.txt_skillsMaxNum.text = param1.maxSkillSlot.toString();
         this.icon && this.icon.body && this.icon.body.dispose();
         this.icon && (this.icon.body = null);
         this.icon.init(int(param1.action_tempID));
         this.natureSkill.icon.clear();
         this.newSkill.clearAllChild(this.newSkill);
         param1.natural_skills && this.natureSkill.setData(param1.getNatural_skill());
         this.deseTxt.text = param1.description;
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

