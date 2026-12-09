package roulettewheelmodule.mvc.view.components
{
   import flash.events.MouseEvent;
   import flash.utils.Dictionary;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotTemplete;
   import mmo.ui.control.window.PopUpWindow;
   import roulettewheelmodule.mvc.view.utils.GL;
   
   public class GoodsComp extends PopUpWindow
   {
      
      public static const NAME:String = "roulettewheelmodule.mvc.view.components.GoodsComp";
      
      public function GoodsComp(param1:String, param2:Dictionary)
      {
         var _loc7_:Slot = null;
         var _loc8_:SlotTemplete = null;
         var _loc9_:int = 0;
         var _loc10_:* = undefined;
         var _loc12_:Number = NaN;
         var _loc13_:ScrollPane = null;
         super();
         setTitleImageData(UIManager.getUISkin("TitlePrompt").bitmapData,-10);
         var _loc3_:UISkin = addChild(UIManager.getUISkin("pane_bg_light")) as UISkin;
         _loc3_.x = 6;
         _loc3_.y = 30;
         var _loc4_:UISprite = addChild(new UISprite()) as UISprite;
         _loc4_.x = 20;
         _loc4_.y = 45;
         var _loc5_:Label = _loc4_.addChild(new Label("",TextFormatLib.format_0xFFED89_12px)) as Label;
         _loc5_.wordWrap = true;
         _loc5_.htmlText = param1;
         _loc5_.width = 270;
         var _loc6_:UIBox = new UIBox();
         _loc6_.lineMaxChildrenNumber = 5;
         _loc6_.rowSpace = 4;
         for(_loc10_ in param2)
         {
            _loc7_ = new Slot();
            _loc8_ = new SlotTemplete();
            _loc8_.tempID = int(_loc10_);
            if(int(param2[_loc10_]) > 1)
            {
               _loc8_.num = int(param2[_loc10_]);
            }
            _loc7_.setItem(_loc8_,false,false,false,false);
            _loc6_.addChild(_loc7_);
            _loc9_++;
         }
         if(_loc9_)
         {
            if(_loc9_ < _loc6_.lineMaxChildrenNumber)
            {
               _loc6_.x = 136 - (_loc6_.width >> 1);
            }
            _loc12_ = 212;
            if(_loc6_.height < _loc12_)
            {
               _loc12_ = Number(_loc6_.height);
            }
            _loc13_ = _loc4_.addChild(new ScrollPane(268,_loc12_)) as ScrollPane;
            _loc13_.addToPane(_loc6_);
            _loc13_.x = 2;
            _loc13_.y = _loc5_.y + _loc5_.textHeight + 10;
         }
         _loc3_.setSize(290,_loc4_.height + 22);
         var _loc11_:Button = addChild(new Button(GL.CONFIRM,null,80)) as Button;
         _loc11_.x = 104;
         _loc11_.y = _loc3_.y + _loc3_.height + 2;
         _loc11_.addEventListener(MouseEvent.CLICK,this._compMouseEvent);
         setSize(300,_loc11_.y + _loc11_.height + 10);
      }
      
      private function _compMouseEvent(param1:MouseEvent) : void
      {
         close();
      }
   }
}

