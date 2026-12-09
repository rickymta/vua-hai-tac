package newHappybigwheelmodule.mvc.view
{
   import flash.events.MouseEvent;
   import game.data.MainData;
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
   
   public class NewGetItemWindow extends PopUpWindow
   {
      
      public static const NAME:String = "Newhappybigwheelmodule.mvc.view.NewGetItemWindow";
      
      private var _goods:UISprite;
      
      private var _paneBG:UISkin;
      
      private var _confirm:Button;
      
      private var _callBack:Function;
      
      public function NewGetItemWindow(param1:Array)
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
      
      private function _setGoods(param1:Array) : void
      {
         var _loc6_:Slot = null;
         var _loc7_:SlotTemplete = null;
         var _loc9_:BellySlot = null;
         var _loc14_:Boolean = false;
         var _loc15_:int = 0;
         var _loc2_:Array = [];
         var _loc3_:int = 0;
         while(_loc3_ < param1.length)
         {
            _loc14_ = false;
            _loc15_ = 0;
            while(_loc15_ < _loc2_.length)
            {
               if(param1[_loc3_].item_template_id == _loc2_[_loc15_].item_template_id)
               {
                  _loc2_[_loc15_].item_num += param1[_loc3_].item_num;
                  _loc14_ = true;
                  break;
               }
               _loc15_++;
            }
            if(!_loc14_)
            {
               _loc2_.push(param1[_loc3_]);
            }
            _loc3_++;
         }
         var _loc4_:String = "";
         var _loc5_:UIBox = new UIBox();
         _loc5_.lineMaxChildrenNumber = 5;
         _loc5_.rowSpace = 4;
         var _loc8_:int = int(_loc2_.length);
         var _loc10_:int = 0;
         while(_loc10_ < _loc8_)
         {
            if(_loc2_[_loc10_].item_template_id == 1)
            {
               _loc9_ = new BellySlot("beili01");
               _loc9_.setTips(_loc2_[_loc10_].item_num / 10000);
               _loc5_.addChild(_loc9_);
               MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num + _loc2_[_loc10_].item_num;
            }
            else
            {
               _loc6_ = new Slot();
               _loc7_ = new SlotTemplete();
               _loc7_.tempID = _loc2_[_loc10_].item_template_id;
               _loc7_.num = _loc2_[_loc10_].item_num;
               _loc6_.setItem(_loc7_,false,false,false,false);
               _loc5_.addChild(_loc6_);
            }
            _loc10_++;
         }
         if(_loc8_ < _loc5_.lineMaxChildrenNumber)
         {
            _loc5_.x = 136 - (_loc5_.width >> 1);
         }
         var _loc11_:Label = this._goods.addChild(new Label("",TextFormatLib.format_0xFFED89_12px)) as Label;
         _loc11_.x = 0;
         _loc11_.y = 0;
         _loc11_.wordWrap = true;
         _loc11_.width = 270;
         _loc11_.htmlText = "<p align=\'center\'>" + Globalization.getString("HappyBigWheelModule.2") + "</p>";
         var _loc12_:Number = 212;
         if(_loc5_.height < _loc12_)
         {
            _loc12_ = Number(_loc5_.height);
         }
         var _loc13_:ScrollPane = this._goods.addChild(new ScrollPane(268,_loc12_)) as ScrollPane;
         _loc13_.addToPane(_loc5_);
         _loc13_.x = 2;
         _loc13_.y = _loc11_.y + _loc11_.textHeight + 10;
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

