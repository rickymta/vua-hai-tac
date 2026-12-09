package blacksmith.mc
{
   import blacksmith.ui.Instruction;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.RadioButton;
   import mmo.ui.control.button.RadioButtonGroup;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.tab.TabPane;
   import mmo.utils.Guid;
   import util.Globalization;
   
   public class EquipPotentialityUI extends Sprite
   {
      
      public static const SHIFT_GOLD:int = 1;
      
      public static const SHIFT_ITEM:int = 2;
      
      public static const SHIFT_FREE:int = 3;
      
      public var tabPanel:TabPane;
      
      public var refreshSp:RefreshUI;
      
      public var radioButtonGroup:RadioButtonGroup;
      
      public var costBely_txt:Label;
      
      public var costGold_txt:Label;
      
      public var instruction:Instruction;
      
      public var bely_fresh_txt:Label;
      
      public var specialist_fresh_txt:Label;
      
      public var master_fresh_txt:Label;
      
      public var guru_fresh_txt:Label;
      
      public var selectedTypeIndex:int;
      
      public var radio_bely:Sprite;
      
      public var radio_specialList:Sprite;
      
      public var radio_master:Sprite;
      
      public var radio_guru:Sprite;
      
      public var radio_freeShift:RadioSprite;
      
      public var radio_goldShift:RadioSprite;
      
      public var radio_itemShift:RadioSprite;
      
      public var free_shift_txt:Label;
      
      public var gold_shift_txt:Label;
      
      public var item_shift_txt:Label;
      
      public var txt_limit:Label;
      
      public var selectedShiftIndex:int;
      
      public var shiftPotentMC:ShiftPotentialMC;
      
      public var btn_shift:Button;
      
      public function EquipPotentialityUI()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("group_bg");
         _loc1_.setSize(435,340);
         _loc1_.x = 0;
         _loc1_.y = 20;
         addChild(_loc1_);
         _loc1_ = UIManager.getUISkin("board_bg");
         _loc1_.setSize(166,218);
         _loc1_.x = 9;
         _loc1_.y = 28;
         addChild(_loc1_);
         _loc1_ = UIManager.getUISkin("arrow");
         _loc1_.x = 178;
         _loc1_.y = 120;
         addChild(_loc1_);
         _loc1_ = UIManager.getUISkin("board_bg");
         _loc1_.setSize(222,218);
         _loc1_.x = 203;
         _loc1_.y = 28;
         addChild(_loc1_);
         var _loc2_:Array = [Globalization.getString("blackSmith.3"),Globalization.getString("blackSmith.4"),Globalization.getString("blackSmith.26")];
         this.tabPanel = new TabPane(_loc2_,0,72,377,100,UIManager.getMultiUISkin("button2"),0);
         this.tabPanel.Gap = 44;
         this.tabPanel.x = 70;
         this.tabPanel.y = 18;
         addChild(this.tabPanel);
         this.refreshSp = new RefreshUI();
         addChild(this.refreshSp);
         this.initInstruction();
         this.initRandomFreshUI();
         this.initFixFreshUI();
         this.initPotentilyShift();
      }
      
      private function initInstruction() : void
      {
         this.instruction = new Instruction();
         this.instruction.y = 375;
         addChild(this.instruction);
      }
      
      private function initFixFreshUI() : void
      {
         var _loc1_:Sprite = new Sprite();
         _loc1_.x = -61;
         _loc1_.y = 240;
         this.tabPanel.addToTab(_loc1_,1);
         var _loc2_:String = Guid.getUID();
         this.radio_specialList = this.createRadio("2",Globalization.getString("blackSmith.10"),_loc2_);
         this.radio_specialList.x = 195;
         _loc1_.addChild(this.radio_specialList);
         this.radio_specialList.addEventListener(MouseEvent.CLICK,this.changeRadioHandler);
         this.radio_master = this.createRadio("3",Globalization.getString("blackSmith.11"),_loc2_);
         this.radio_master.y = 26;
         _loc1_.addChild(this.radio_master);
         this.radio_master.addEventListener(MouseEvent.CLICK,this.changeRadioHandler);
         this.radio_guru = this.createRadio("4",Globalization.getString("blackSmith.12"),_loc2_);
         this.radio_guru.x = 195;
         this.radio_guru.y = 26;
         _loc1_.addChild(this.radio_guru);
         this.radio_guru.addEventListener(MouseEvent.CLICK,this.changeRadioHandler);
         this.radio_bely = this.createRadio("1",Globalization.getString("blackSmith.13"),_loc2_);
         _loc1_.addChild(this.radio_bely);
         this.radio_bely.addEventListener(MouseEvent.CLICK,this.changeRadioHandler);
         this.selectedTypeIndex = 1;
         this.bely_fresh_txt = this.createLabel(TextFormatLib.format_verdana_0xFFF5CE_12px,[FilterLib.glow_0x272727],85,1,45,"center");
         _loc1_.addChild(this.bely_fresh_txt);
         this.specialist_fresh_txt = this.createLabel(TextFormatLib.format_verdana_0xFFF600_12px,[FilterLib.glow_0x272727],280,1,45,"center");
         _loc1_.addChild(this.specialist_fresh_txt);
         this.master_fresh_txt = this.createLabel(TextFormatLib.format_verdana_0xFFF600_12px,[FilterLib.glow_0x272727],85,27,45,"center");
         _loc1_.addChild(this.master_fresh_txt);
         this.guru_fresh_txt = this.createLabel(TextFormatLib.format_verdana_0xFFF600_12px,[FilterLib.glow_0x272727],280,27,45,"center");
         _loc1_.addChild(this.guru_fresh_txt);
      }
      
      private function initPotentilyShift() : void
      {
         var _loc1_:Sprite = new Sprite();
         _loc1_.x = -5;
         _loc1_.y = 230;
         this.tabPanel.addToTab(_loc1_,2);
         this.shiftPotentMC = new ShiftPotentialMC();
         this.shiftPotentMC.x = -51;
         this.tabPanel.addToTab(this.shiftPotentMC,2);
         var _loc2_:String = Guid.getUID();
         this.radio_freeShift = new RadioSprite(SHIFT_FREE,Globalization.getString("blackSmith.27"),_loc2_,"text_bg_2",246,22,0);
         _loc1_.addChild(this.radio_freeShift);
         this.radio_freeShift.addEventListener(MouseEvent.CLICK,this.changeShiftRadioHandler);
         this.txt_limit = new Label(Globalization.getString("fresh.27"),TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.txt_limit.x = 25;
         this.txt_limit.visible = false;
         _loc1_.addChild(this.txt_limit);
         this.radio_goldShift = new RadioSprite(SHIFT_GOLD,Globalization.getString("blackSmith.28"),_loc2_,"text_bg_2",246,22,0);
         this.radio_goldShift.y = 26;
         _loc1_.addChild(this.radio_goldShift);
         this.radio_goldShift.addEventListener(MouseEvent.CLICK,this.changeShiftRadioHandler);
         this.radio_itemShift = new RadioSprite(SHIFT_ITEM,Globalization.getString("blackSmith.29"),_loc2_,"text_bg_2",246,22,0);
         this.radio_itemShift.y = 52;
         _loc1_.addChild(this.radio_itemShift);
         this.radio_itemShift.addEventListener(MouseEvent.CLICK,this.changeShiftRadioHandler);
         this.selectedShiftIndex = 1;
         this.radio_goldShift.radio.dispatchEvent(new MouseEvent(MouseEvent.CLICK));
         this.free_shift_txt = this.createLabel(TextFormatLib.format_Verdana_0xFFB932_12px,[FilterLib.glow_0x272727],115,1,140,"left");
         this.radio_freeShift.addChild(this.free_shift_txt);
         this.gold_shift_txt = this.createLabel(TextFormatLib.format_Verdana_0xFFB932_12px,[FilterLib.glow_0x272727],115,1,140,"left");
         this.radio_goldShift.addChild(this.gold_shift_txt);
         this.item_shift_txt = this.createLabel(TextFormatLib.format_Verdana_0xFFB932_12px,[FilterLib.glow_0x272727],115,1,140,"left");
         this.radio_itemShift.addChild(this.item_shift_txt);
         this.btn_shift = new Button(Globalization.getString("fresh.22"),TextFormatLib.format_0xFFB932_12px,86);
         this.btn_shift.x = 84;
         this.btn_shift.y = 78;
         this.btn_shift.enabled = false;
         _loc1_.addChild(this.btn_shift);
         var _loc3_:Label = new Label(Globalization.getString("fresh.23"),TextFormatLib.format_0xFF0000_12px,[FilterLib.glow_0x272727]);
         _loc3_.x = 166;
         _loc3_.y = 82;
         _loc1_.addChild(_loc3_);
      }
      
      private function changeShiftRadioHandler(param1:MouseEvent) : void
      {
         this.selectedShiftIndex = RadioSprite(param1.currentTarget).index;
      }
      
      public function freshState() : void
      {
      }
      
      private function createRadio(param1:String, param2:String, param3:String, param4:String = "level_bg", param5:int = 140, param6:int = 0, param7:int = 22) : Sprite
      {
         var _loc8_:Sprite = new Sprite();
         _loc8_.name = param1;
         var _loc9_:UISkin = UIManager.getUISkin(param4);
         _loc9_.width = param5;
         param6 && (_loc9_.height = param6);
         _loc9_.x = param7;
         _loc9_.y = 0;
         _loc8_.addChild(_loc9_);
         var _loc10_:RadioButton = new RadioButton(param2,TextFormatLib.format_0xFFB932_12px,param3,false,UIManager.getMultiUISkin("btn_radio2"));
         _loc10_.setTextOffset(28,0);
         _loc10_.name = param1;
         _loc10_.x = 4;
         _loc8_.addChild(_loc10_);
         _loc10_.dispatchEvent(new MouseEvent(MouseEvent.CLICK));
         return _loc8_;
      }
      
      private function changeRadioHandler(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         this.selectedTypeIndex = int(param1.currentTarget.name);
         dispatchEvent(new Event("changRadio"));
      }
      
      private function createLabel(param1:TextFormat, param2:Array, param3:int, param4:int, param5:int = 0, param6:String = "left") : Label
      {
         var _loc7_:Label = new Label("",param1,param2);
         _loc7_.autoSize = param6;
         _loc7_.x = param3;
         _loc7_.y = param4;
         param5 && (_loc7_.width = param5);
         return _loc7_;
      }
      
      private function initRandomFreshUI() : void
      {
         var _loc1_:Sprite = new Sprite();
         _loc1_.x = -5;
         _loc1_.y = 240;
         this.tabPanel.addToTab(_loc1_,0);
         this.radioButtonGroup = new RadioButtonGroup(TextFormatLib.format_0xFFB932_12px);
         this.radioButtonGroup.btnNames = [Globalization.getString("blackSmith.14"),Globalization.getString("blackSmith.15")];
         this.radioButtonGroup.space = 5;
         this.radioButtonGroup.x = 0;
         this.radioButtonGroup.y = 2;
         this.radioButtonGroup.selectedIndex = 0;
         _loc1_.addChild(this.radioButtonGroup);
         var _loc2_:UISkin = UIManager.getUISkin("level_bg");
         _loc2_.width = 140;
         _loc2_.x = 90;
         _loc2_.y = 2;
         _loc1_.addChild(_loc2_);
         _loc2_ = UIManager.getUISkin("level_bg");
         _loc2_.width = 140;
         _loc2_.x = 90;
         _loc2_.y = 26;
         _loc1_.addChild(_loc2_);
         var _loc3_:Label = new Label(Globalization.getString("blackSmith.16"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc3_.x = 94;
         _loc3_.y = 26;
         _loc1_.addChild(_loc3_);
         var _loc4_:Label = new Label(Globalization.getString("blackSmith.17"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc4_.x = 94;
         _loc4_.y = 2;
         _loc1_.addChild(_loc4_);
         this.costBely_txt = new Label("",TextFormatLib.format_0xFFFFFF_12px,[FilterLib.glow_0x272727]);
         this.costBely_txt.autoSize = "center";
         this.costBely_txt.x = 152;
         this.costBely_txt.y = 2;
         this.costBely_txt.width = 76;
         _loc1_.addChild(this.costBely_txt);
         this.costGold_txt = new Label("",TextFormatLib.format_0xFFF600_12px,[FilterLib.glow_0x272727]);
         this.costGold_txt.autoSize = "center";
         this.costGold_txt.x = 152;
         this.costGold_txt.y = 26;
         this.costGold_txt.width = 76;
         _loc1_.addChild(this.costGold_txt);
      }
   }
}

