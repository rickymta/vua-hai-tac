package blacksmith.mc
{
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.text.TextFormat;
   import game.items.framework.items.Equipment;
   import game.manager.UIManager;
   import game.stringformat.StringFormatter;
   import mmo.ext.color.ColorLib;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.SlotItem;
   import mmo.ui.control.text.RichTextArea;
   
   public class ShiftPotentialMC extends Sprite
   {
      
      public static const NULL_POTENTILY:int = 1;
      
      public static const HAS_POTENTILY:int = 2;
      
      public var left_name_txt:Label;
      
      public var left_icon_ldr:ItemIcon;
      
      public var left_potential_txt:Label;
      
      public var left_potentialList_txt:Label;
      
      public var left_reinforce_txt:Label;
      
      public var left_value_txt:Label;
      
      public var right_name_txt:Label;
      
      public var right_icon_ldr:ItemIcon;
      
      public var right_potential_txt:Label;
      
      public var right_potentialList_txt:Label;
      
      public var right_aim_potentialList_txt:Label;
      
      public var addtion_potentialList_txt:RichTextArea;
      
      public var max_potentialList_txt:Label;
      
      public var right_reinforce_txt:Label;
      
      public var right_value_txt:Label;
      
      public var left_null_MC:UISkin;
      
      public var right_null_MC:UISkin;
      
      public var bg_arrow:UISkin;
      
      public function ShiftPotentialMC()
      {
         super();
         this.left_null_MC = UIManager.getUISkin("question_blue");
         this.left_null_MC.x = 50;
         this.left_null_MC.y = 114;
         addChild(this.left_null_MC);
         this.left_name_txt = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.left_name_txt.autoSize = "right";
         this.left_name_txt.x = 3;
         this.left_name_txt.y = 16;
         this.left_name_txt.width = 100;
         addChild(this.left_name_txt);
         this.left_reinforce_txt = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.left_reinforce_txt.x = 106;
         this.left_reinforce_txt.y = 16;
         addChild(this.left_reinforce_txt);
         this.left_icon_ldr = new ItemIcon(UIManager.getUISkin("fu_equip"));
         this.left_icon_ldr.x = 50;
         this.left_icon_ldr.y = 42;
         addChild(this.left_icon_ldr);
         this.left_potential_txt = new Label("",TextFormatLib.format_0xFFB932_12px,[]);
         this.left_potential_txt.y = 98;
         this.left_potential_txt.textColor = ColorLib.purple;
         addChild(this.left_potential_txt);
         var _loc1_:TextFormat = TextFormatLib.format_0x00FF00_12px;
         _loc1_.leading = 4;
         this.left_potentialList_txt = new Label("",_loc1_,[FilterLib.glow_0x272727]);
         _loc1_.leading = 0;
         this.left_potentialList_txt.x = 16;
         this.left_potentialList_txt.y = 122;
         this.left_potentialList_txt.textColor = ColorLib.purple;
         addChild(this.left_potentialList_txt);
         this.right_null_MC = UIManager.getUISkin("question_blue");
         this.right_null_MC.x = 270;
         this.right_null_MC.y = 114;
         addChild(this.right_null_MC);
         this.right_name_txt = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.right_name_txt.autoSize = "right";
         this.right_name_txt.x = 205;
         this.right_name_txt.y = 16;
         this.right_name_txt.width = 100;
         addChild(this.right_name_txt);
         this.right_reinforce_txt = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.right_reinforce_txt.x = 310;
         this.right_reinforce_txt.y = 16;
         addChild(this.right_reinforce_txt);
         this.right_icon_ldr = new ItemIcon(UIManager.getUISkin("main_equip"));
         this.right_icon_ldr.x = 270;
         this.right_icon_ldr.y = 42;
         addChild(this.right_icon_ldr);
         this.right_potential_txt = new Label("",TextFormatLib.format_0xFFB932_12px,[]);
         this.right_potential_txt.x = 193;
         this.right_potential_txt.y = 98;
         this.right_potential_txt.textColor = ColorLib.purple;
         addChild(this.right_potential_txt);
         _loc1_ = TextFormatLib.format_0x00FF00_12px;
         _loc1_.leading = 4;
         this.right_potentialList_txt = new Label("",_loc1_,[FilterLib.glow_0x272727]);
         this.right_aim_potentialList_txt = new Label("",_loc1_,[FilterLib.glow_0x272727]);
         _loc1_.leading = 0;
         this.right_potentialList_txt.x = 198;
         this.right_potentialList_txt.y = 122;
         this.right_potentialList_txt.textColor = ColorLib.purple;
         addChild(this.right_potentialList_txt);
         this.right_aim_potentialList_txt.x = 314;
         this.right_aim_potentialList_txt.y = 122;
         this.right_aim_potentialList_txt.textColor = ColorLib.purple;
         addChild(this.right_aim_potentialList_txt);
         this.bg_arrow = UIManager.getUISkin("arrow_small");
         this.bg_arrow.x = 295;
         this.bg_arrow.y = 144;
         addChild(this.bg_arrow);
         this.left_icon_ldr.addEventListener(ItemIcon.CLEARINFO,this.clearLeft);
         this.right_icon_ldr.addEventListener(ItemIcon.CLEARINFO,this.clearRight);
      }
      
      public function setLeft(param1:Equipment, param2:int) : void
      {
         this.left_null_MC.visible = false;
         this.left_icon_ldr.clearInfo();
         this.left_icon_ldr.item = param1;
         var _loc3_:SlotItem = new SlotItem();
         _loc3_.item = param1;
         this.left_icon_ldr.setItem(_loc3_,false,true,true,false);
         this.left_name_txt.htmlText = param1.name;
         this.left_reinforce_txt.text = "+" + param1.reinforce_level;
         var _loc4_:* = param1.potentiality;
         this.left_potential_txt.htmlText = StringFormatter.format({
            "max":param2,
            "potentiality":_loc4_
         },StringFormatter.MODE_REFRESH_POTENTIAL);
         this.left_potentialList_txt.htmlText = StringFormatter.format(param1.potentiality,StringFormatter.MODE_REFRESH_POTENTIAL_LIST);
      }
      
      public function setRight(param1:Equipment, param2:int) : void
      {
         this.right_null_MC.visible = false;
         this.right_icon_ldr.clearInfo();
         this.right_icon_ldr.item = param1;
         var _loc3_:SlotItem = new SlotItem();
         _loc3_.item = param1;
         this.right_icon_ldr.setItem(_loc3_,false,true,true,false);
         this.right_name_txt.htmlText = param1.name;
         this.right_reinforce_txt.text = "+" + param1.reinforce_level;
         var _loc4_:* = param1.potentiality;
         this.right_potential_txt.htmlText = StringFormatter.format({
            "max":param2,
            "potentiality":_loc4_
         },StringFormatter.MODE_REFRESH_POTENTIAL);
         this.right_potentialList_txt.htmlText = StringFormatter.format(param1.potentiality,StringFormatter.MODE_REFRESH_POTENTIAL_LIST);
      }
      
      public function setAimPotentialList(param1:String) : void
      {
         this.right_aim_potentialList_txt.htmlText = param1;
         this.bg_arrow.visible = param1 != "";
      }
      
      public function clearLeft(param1:Event = null) : void
      {
         this.left_potentialList_txt.text = "";
         this.left_icon_ldr.clearInfo();
         this.left_icon_ldr.dropItem = null;
         this.left_icon_ldr.item = null;
         this.left_null_MC.visible = true;
         this.left_name_txt.htmlText = "";
         this.left_reinforce_txt.htmlText = "";
         this.left_potential_txt.htmlText = "";
         this.left_potentialList_txt.htmlText = "";
         this.right_aim_potentialList_txt.htmlText = "";
         param1 && dispatchEvent(param1);
      }
      
      public function clearRight(param1:Event = null) : void
      {
         this.right_potentialList_txt.text = "";
         this.right_icon_ldr.clearInfo();
         this.right_icon_ldr.dropItem = null;
         this.right_icon_ldr.item = null;
         this.right_null_MC.visible = true;
         this.right_name_txt.htmlText = "";
         this.right_reinforce_txt.htmlText = "";
         this.right_potential_txt.htmlText = "";
         this.right_potentialList_txt.htmlText = "";
         this.right_aim_potentialList_txt.htmlText = "";
         this.bg_arrow.visible = false;
         param1 && dispatchEvent(param1);
      }
   }
}

