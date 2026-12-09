package digtreasuremodule.mvc.view.components
{
   import digtreasuremodule.mvc.view.utils.GL;
   import digtreasuremodule.mvc.view.utils.TextureName;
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
   
   public class GoodsComp extends PopUpWindow
   {
      
      public static const NAME:String = "digtreasuremodule.mvc.view.components.GoodsComp";
      
      private var _goods:UISprite;
      
      private var _paneBG:UISkin;
      
      private var _confirm:Button;
      
      public function GoodsComp(param1:Vector.<Vector.<String>>)
      {
         super();
         isLive = true;
         setTitleImageData(UIManager.getUISkin(TextureName.TITLE_PROMPT).bitmapData,-10);
         this._paneBG = addChild(UIManager.getUISkin(TextureName.PANE_BG_LIGHT)) as UISkin;
         this._paneBG.x = 6;
         this._paneBG.y = 30;
         this._goods = addChild(new UISprite()) as UISprite;
         this._goods.x = 20;
         this._goods.y = 45;
         this._setGoods(param1);
         this._paneBG.setSize(290,this._goods.height + 20);
         this._confirm = addChild(new Button(Globalization.getString(GL.CONFIRM),null,80,UIManager.getMultiUISkin(TextureName.BTN_NORMAL))) as Button;
         this._confirm.x = 104;
         this._confirm.y = this._paneBG.y + this._paneBG.height + 2;
         this._confirm.addEventListener(MouseEvent.CLICK,this._compMouseEvent);
         setSize(300,this._confirm.y + this._confirm.height + 10);
      }
      
      private function _setGoods(param1:Vector.<Vector.<String>>) : void
      {
         var _loc5_:Slot = null;
         var _loc6_:SlotTemplete = null;
         var _loc2_:Label = this._goods.addChild(new Label("",TextFormatLib.format_0xFFED89_12px)) as Label;
         _loc2_.wordWrap = true;
         var _loc3_:String = "";
         var _loc4_:UIBox = new UIBox();
         _loc4_.lineMaxChildrenNumber = 5;
         _loc4_.rowSpace = 4;
         var _loc7_:int = int(param1.length);
         var _loc8_:int = 0;
         while(_loc8_ < _loc7_)
         {
            _loc5_ = new Slot();
            _loc6_ = new SlotTemplete();
            _loc6_.tempID = int(param1[_loc8_][0]);
            if(param1[_loc8_][1])
            {
               _loc6_.num = int(param1[_loc8_][1]);
            }
            _loc5_.setItem(_loc6_,false,false,false,false);
            _loc4_.addChild(_loc5_);
            if(_loc8_)
            {
               _loc3_ += "，" + param1[_loc8_][2];
            }
            else
            {
               _loc3_ += param1[_loc8_][2];
            }
            _loc8_++;
         }
         if(_loc7_ < _loc4_.lineMaxChildrenNumber)
         {
            _loc4_.x = 136 - (_loc4_.width >> 1);
         }
         _loc2_.htmlText = Globalization.getString(GL.GOODS_TIP) + _loc3_;
         _loc2_.width = 270;
         var _loc9_:Number = 212;
         if(_loc4_.height < _loc9_)
         {
            _loc9_ = Number(_loc4_.height);
         }
         var _loc10_:ScrollPane = this._goods.addChild(new ScrollPane(268,_loc9_)) as ScrollPane;
         _loc10_.addToPane(_loc4_);
         _loc10_.x = 2;
         _loc10_.y = _loc2_.y + _loc2_.textHeight + 10;
      }
      
      public function updateData(param1:Vector.<Vector.<String>>) : void
      {
         while(this._goods.numChildren)
         {
            this._goods.removeChildAt(0);
         }
         this._setGoods(param1);
         this._paneBG.setSize(290,this._goods.height + 20);
         this._confirm.y = this._paneBG.y + this._paneBG.height + 2;
         this._confirm.addEventListener(MouseEvent.CLICK,this._compMouseEvent);
         setSize(300,this._confirm.y + this._confirm.height + 10);
      }
      
      private function _compMouseEvent(param1:MouseEvent) : void
      {
         close();
      }
   }
}

