package expeditionWord.view
{
   import flash.events.MouseEvent;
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
   import util.Globalization;
   
   public class GetItemWindow extends PopUpWindow
   {
      
      public static const NAME:String = "GetItemWindow";
      
      private var _goods:UISprite;
      
      private var _paneBG:UISkin;
      
      private var _confirm:Button;
      
      private var _callBack:Function;
      
      public function GetItemWindow(param1:Object)
      {
         super();
         isLive = false;
         setTitleImageData(UIManager.getUISkin("TitlePrompt").bitmapData,-10);
         this._paneBG = addChild(UIManager.getUISkin("pane_bg_light")) as UISkin;
         this._paneBG.x = 6;
         this._paneBG.y = 30;
         this._goods = addChild(new UISprite()) as UISprite;
         this._goods.x = 20;
         this._goods.y = 45;
         this._setGoods(param1);
         this._paneBG.setSize(290,this._goods.height + 20);
         this._confirm = addChild(new Button(Globalization.getString("Globalization.37"),null,80)) as Button;
         this._confirm.x = 110;
         this._confirm.y = this._paneBG.y + this._paneBG.height + 2;
         this._confirm.addEventListener(MouseEvent.CLICK,this._compMouseEvent);
         setSize(300,this._confirm.y + this._confirm.height + 10);
      }
      
      private function _setGoods(param1:Object) : void
      {
         var _loc4_:Slot = null;
         var _loc5_:SlotTemplete = null;
         var _loc7_:* = undefined;
         var _loc2_:String = "";
         var _loc3_:UIBox = new UIBox();
         _loc3_.lineMaxChildrenNumber = 5;
         _loc3_.rowSpace = 4;
         var _loc6_:Array = [];
         for(_loc7_ in param1)
         {
            _loc4_ = new Slot();
            _loc5_ = new SlotTemplete();
            _loc5_.tempID = _loc7_;
            _loc5_.num = param1[_loc7_];
            _loc4_.setItem(_loc5_,false,false,false,false);
            _loc3_.addChild(_loc4_);
            _loc6_.push(_loc4_);
         }
         if(_loc6_.length < _loc3_.lineMaxChildrenNumber)
         {
            _loc3_.x = 136 - (_loc3_.width >> 1);
         }
         var _loc8_:Label = this._goods.addChild(new Label("",TextFormatLib.format_0xFFED89_12px)) as Label;
         _loc8_.x = 0;
         _loc8_.y = 0;
         _loc8_.wordWrap = true;
         _loc8_.width = 270;
         _loc8_.htmlText = "<p align=\'center\'>" + Globalization.getString("HappyBigWheelModule.2") + "</p>";
         var _loc9_:Number = 212;
         if(_loc3_.height < _loc9_)
         {
            _loc9_ = Number(_loc3_.height);
         }
         var _loc10_:ScrollPane = this._goods.addChild(new ScrollPane(268,_loc9_)) as ScrollPane;
         _loc10_.addToPane(_loc3_);
         _loc10_.x = 2;
         _loc10_.y = _loc8_.y + _loc8_.textHeight + 10;
      }
      
      private function _compMouseEvent(param1:MouseEvent) : void
      {
         this.close();
      }
      
      override public function close() : void
      {
         super.close();
      }
   }
}

