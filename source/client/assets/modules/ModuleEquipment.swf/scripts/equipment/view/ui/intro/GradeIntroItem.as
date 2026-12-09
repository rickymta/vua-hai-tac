package equipment.view.ui.intro
{
   import flash.display.Sprite;
   import flash.text.TextFieldAutoSize;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotTemplete;
   import util.Globalization;
   
   public class GradeIntroItem extends UISprite
   {
      
      public function GradeIntroItem(param1:int, param2:String, param3:Array, param4:Array)
      {
         var _loc10_:int = 0;
         var _loc11_:UISkin = null;
         var _loc12_:UIBox = null;
         var _loc13_:int = 0;
         var _loc14_:Label = null;
         var _loc15_:Label = null;
         var _loc16_:Slot = null;
         var _loc17_:SlotTemplete = null;
         var _loc18_:Slot = null;
         var _loc19_:SlotTemplete = null;
         super();
         var _loc5_:UISkin = UIManager.getUISkin("bg_hero_normal");
         _loc5_.setSize(472,111);
         this.addChild(_loc5_);
         var _loc6_:Sprite = new Sprite();
         this.addChild(_loc6_);
         var _loc7_:UISkin = UIManager.getUISkin("g" + param1);
         _loc7_.x = 26;
         _loc7_.y = 22;
         _loc6_.addChild(_loc7_);
         if(param2 != "")
         {
            _loc14_ = new Label(Globalization.getString("equipment.63"),TextFormatLib.format_verdana_0xffed89_12px,null,true);
            _loc14_.y = 60;
            _loc14_.width = 97;
            _loc14_.autoSize = TextFieldAutoSize.CENTER;
            _loc6_.addChild(_loc14_);
            _loc15_ = new Label("(" + param2 + ")",TextFormatLib.format_verdana_0xffed89_12px,null,true);
            _loc15_.y = _loc14_.y + _loc14_.height;
            _loc15_.width = 97;
            _loc15_.autoSize = TextFieldAutoSize.CENTER;
            _loc6_.addChild(_loc15_);
         }
         var _loc8_:UISkin = UIManager.getUISkin("split_vertical");
         _loc8_.x = 97;
         this.addChild(_loc8_);
         var _loc9_:UIBox = new UIBox();
         _loc9_.x = 108;
         _loc9_.y = 5;
         _loc9_.lineMaxChildrenNumber = 3;
         _loc9_.lineSpace = 6;
         _loc9_.rowSpace = 10;
         this.addChild(_loc9_);
         for each(_loc10_ in param3)
         {
            _loc16_ = new Slot();
            _loc17_ = new SlotTemplete();
            _loc17_.tempID = _loc10_;
            _loc16_.setItem(_loc17_,false,false,false,false);
            _loc9_.addChild(_loc16_);
         }
         _loc11_ = UIManager.getUISkin("split_vertical");
         _loc11_.x = 284;
         this.addChild(_loc11_);
         _loc12_ = new UIBox();
         _loc12_.x = 298;
         _loc12_.y = 5;
         _loc12_.lineMaxChildrenNumber = 3;
         _loc12_.lineSpace = 6;
         _loc12_.rowSpace = 10;
         this.addChild(_loc12_);
         for each(_loc13_ in param4)
         {
            _loc18_ = new Slot();
            _loc19_ = new SlotTemplete();
            _loc19_.tempID = _loc13_;
            _loc18_.setItem(_loc19_,false,false,false,false);
            _loc12_.addChild(_loc18_);
         }
      }
   }
}

